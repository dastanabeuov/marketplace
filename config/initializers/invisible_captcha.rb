# frozen_string_literal: true

# Невидимая защита форм входа/регистрации от ботов (без внешних сервисов):
# - honeypot: скрытое поле, которое заполняют только боты;
# - spinner: токен формы в сессии — отсекает POST без загрузки формы;
# - timestamp: форма отправлена быстрее порога — почти наверняка бот.
# Подключение в контроллерах — concern SpamProtection.
InvisibleCaptcha.setup do |config|
  config.timestamp_threshold = 3
  config.timestamp_error_message = -> { I18n.t("spam_protection.too_fast") }
  # Иначе секрет генерируется заново в каждом процессе Puma.
  config.secret = Rails.application.secret_key_base
end
