class AddUniqueIndexToLikes < ActiveRecord::Migration[8.1]
  def change
    add_index :likes, [ :likeable_type, :likeable_id, :user_id ], unique: true
  end
end
