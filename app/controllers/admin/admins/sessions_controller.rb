class Admin::Admins::SessionsController < Devise::SessionsController
  include SpamProtection

  layout "admin"

  # Без порога по времени — см. Users::SessionsController.
  protect_from_spam only: :create, timestamp_enabled: false
end
