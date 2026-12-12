class AddTempleIdToUsers < ActiveRecord::Migration[8.1]
  def change
    add_reference :users, :temple, null: false, foreign_key: true
  end
end
