require "rails_helper"

# Защита форм входа/регистрации: invisible_captcha (honeypot, spinner, порог
# по времени), rack-attack и блокировка админа (Devise :lockable).
RSpec.describe "Защита форм входа и регистрации", type: :request do
  include ActiveSupport::Testing::TimeHelpers

  let(:password) { "Secret-pass-123" }
  let(:signup_fields) do
    {
      email: "new-user@example.com", password: password, password_confirmation: password,
      first_name: "Иван", last_name: "Иванов", phone_number: "+77001234567",
      company_name: "ТОО Тест", delivery_address: "Алматы"
    }
  end

  # Открывает форму и возвращает токен spinner, который она отрисовала.
  def open_form(path)
    get path
    expect(response).to have_http_status(:ok)
    spinner = Nokogiri::HTML(response.body).at_css("input[name=spinner]")
    expect(spinner).to be_present, "на #{path} нет полей invisible_captcha"
    spinner["value"]
  end

  def honeypot_names
    InvisibleCaptcha.honeypots
  end

  describe "регистрация" do
    it "человек, заполнявший форму дольше порога, регистрируется" do
      spinner = open_form(new_user_registration_path)
      travel 5.seconds

      expect {
        post user_registration_path, params: { user: signup_fields, spinner: spinner }
      }.to change(User, :count).by(1)
    end

    it "отправка быстрее порога отклоняется" do
      spinner = open_form(new_user_registration_path)

      expect {
        post user_registration_path, params: { user: signup_fields, spinner: spinner }
      }.not_to change(User, :count)
      expect(flash[:error]).to eq(I18n.t("spam_protection.too_fast"))
    end

    it "заполненный honeypot отклоняется с сообщением, а не пустой страницей" do
      spinner = open_form(new_user_registration_path)
      travel 5.seconds

      expect {
        post user_registration_path,
             params: { user: signup_fields, spinner: spinner, honeypot_names.first => "spam" }
      }.not_to change(User, :count)
      expect(response).to have_http_status(:redirect)
      expect(flash[:alert]).to eq(I18n.t("spam_protection.rejected"))
    end

    it "POST без загрузки формы (бот бьёт прямо в /users) отклоняется" do
      expect {
        post user_registration_path, params: { user: signup_fields }
      }.not_to change(User, :count)
    end

    it "новый пароль короче 8 символов не принимается" do
      spinner = open_form(new_user_registration_path)
      travel 5.seconds

      expect {
        post user_registration_path,
             params: { user: signup_fields.merge(password: "1234567", password_confirmation: "1234567"),
                       spinner: spinner }
      }.not_to change(User, :count)
    end
  end

  describe "вход пользователя" do
    let!(:user) do
      User.create!(signup_fields.merge(email: "user@example.com")).tap(&:confirm)
    end

    it "входит сразу после открытия формы (автозаполнение — не спам)" do
      spinner = open_form(new_user_session_path)

      post user_session_path,
           params: { user: { email: user.email, password: password }, spinner: spinner }
      expect(response).to have_http_status(:redirect)
      expect(controller.current_user).to eq(user)
    end

    it "без токена формы не входит даже с верным паролем" do
      post user_session_path, params: { user: { email: user.email, password: password } }

      expect(flash[:alert]).to eq(I18n.t("spam_protection.rejected"))
      expect(controller.current_user).to be_nil
    end
  end

  describe "сброс пароля" do
    it "не раскрывает, зарегистрирован ли email (paranoid)" do
      spinner = open_form(new_user_password_path)
      travel 5.seconds

      post user_password_path, params: { user: { email: "nobody@example.com" }, spinner: spinner }
      expect(flash[:notice]).to eq(I18n.t("devise.passwords.send_paranoid_instructions"))
    end
  end

  describe "вход в админку" do
    let!(:admin) { AdminUser.create!(email: "admin@example.com", password: password) }

    def admin_login(pass)
      spinner = open_form(new_admin_user_session_path)
      post admin_user_session_path,
           params: { admin_user: { email: admin.email, password: pass }, spinner: spinner }
    end

    it "форма защищена honeypot" do
      open_form(new_admin_user_session_path)
    end

    it "после 5 неверных паролей блокирует вход на 30 минут" do
      5.times { admin_login("wrong-password") }
      expect(admin.reload.access_locked?).to be(true)

      admin_login(password)
      expect(controller.current_admin_user).to be_nil

      travel 31.minutes
      admin_login(password)
      expect(controller.current_admin_user).to eq(admin)
    end
  end

  describe "rack-attack" do
    around do |example|
      store = Rack::Attack.cache.store
      Rack::Attack.cache.store = ActiveSupport::Cache::MemoryStore.new
      Rack::Attack.enabled = true
      example.run
    ensure
      Rack::Attack.enabled = false
      Rack::Attack.cache.store = store
    end

    it "ограничивает письма на один email: не больше 3 в час" do
      statuses = Array.new(4) do |i|
        post user_password_path, params: { user: { email: "victim@example.com" } },
                                 headers: { "REMOTE_ADDR" => "10.0.0.#{i + 1}" }
        response.status
      end
      expect(statuses.last).to eq(429)
      expect(statuses.first(3)).not_to include(429)
    end

    it "ограничивает формы с письмами по IP" do
      statuses = Array.new(6) do |i|
        post user_confirmation_path, params: { user: { email: "u#{i}@example.com" } },
                                     headers: { "REMOTE_ADDR" => "10.0.1.1" }
        response.status
      end
      expect(statuses.last).to eq(429)
    end

    it "вход в админку: не больше 5 попыток в минуту с IP" do
      statuses = Array.new(6) do
        post admin_user_session_path, params: { admin_user: { email: "x@example.com", password: "x" } },
                                      headers: { "REMOTE_ADDR" => "10.0.2.1" }
        response.status
      end
      expect(statuses.last).to eq(429)
    end
  end

  it "заказ больше не создаётся GET-запросом (CSRF)" do
    expect(Rails.application.routes.recognize_path("/orders/create", method: :get))
      .not_to include(action: "create")
  rescue ActionController::RoutingError
    # маршрута нет — то, что нужно
  end
end
