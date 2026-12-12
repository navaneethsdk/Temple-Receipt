class CreatePoojas < ActiveRecord::Migration[8.1]
  def change
    create_table :poojas do |t|
      t.string :name_ml, null: false
      t.string :name_en, null: false

      t.timestamps
    end
  end
end
