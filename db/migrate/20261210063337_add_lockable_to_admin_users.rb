# Devise :lockable для админов — блокировка после серии неверных паролей.
class AddLockableToAdminUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :admin_users, :failed_attempts, :integer, default: 0, null: false
    add_column :admin_users, :locked_at, :datetime
  end
end
