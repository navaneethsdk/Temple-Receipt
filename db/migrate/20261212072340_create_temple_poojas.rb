class CreateTemplePoojas < ActiveRecord::Migration[8.1]
  def change
    create_table :temple_poojas do |t|
      t.references :temple, null: false, foreign_key: true
      t.references :pooja, null: false, foreign_key: true
      t.integer :price

      t.timestamps
    end
  end
end
