class AdminUser < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  # lockable: 5 неверных паролей подряд — вход закрыт на 30 минут.
  # Снимается только по времени (письма для разблокировки у админов нет,
  # см. skip: :unlocks в routes.rb), поэтому unlock_token не нужен.
  devise :database_authenticatable, :rememberable, :trackable, :validatable,
         :lockable, lock_strategy: :failed_attempts, unlock_strategy: :time,
         maximum_attempts: 5, unlock_in: 30.minutes
end
