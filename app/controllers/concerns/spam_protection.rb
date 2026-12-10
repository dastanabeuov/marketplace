# frozen_string_literal: true

# Защита форм Devise от ботов через invisible_captcha.
#
#   protect_from_spam only: :create
#   protect_from_spam only: :create, timestamp_enabled: false
#
# prepend обязателен: Devise в before_action require_no_authentication уже
# аутентифицирует пользователя по params — проверка должна идти раньше.
#
# Сработавшая проверка не отдаёт пустую страницу (поведение гема по умолчанию),
# а возвращает на форму с сообщением: живой человек, открывший форму в двух
# вкладках, просто отправит её ещё раз.
module SpamProtection
  extend ActiveSupport::Concern

  class_methods do
    def protect_from_spam(**options)
      invisible_captcha(prepend: true, on_spam: :reject_spam, **options)
    end
  end

  private

  def reject_spam
    redirect_back fallback_location: root_path, alert: I18n.t("spam_protection.rejected")
  end
end
