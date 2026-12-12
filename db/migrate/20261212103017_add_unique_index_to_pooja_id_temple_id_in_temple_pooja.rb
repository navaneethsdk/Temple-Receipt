class AddUniqueIndexToPoojaIdTempleIdInTemplePooja < ActiveRecord::Migration[8.1]
  def change
    add_index :temple_poojas, [ :pooja_id, :temple_id ], unique: true
  end
end
