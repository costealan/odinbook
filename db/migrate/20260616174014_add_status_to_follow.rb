class AddStatusToFollow < ActiveRecord::Migration[8.1]
  def change
    add_column :follows, :status, :integer, default: 0, null: false
  end
end
