class AddUniqueIndexToEmailAndTempleIdOnUsers < ActiveRecord::Migration[8.1]
  def change
    remove_index :users, :email_address
    add_index :users, [ :email_address, :temple_id ], unique: true
  end
end
