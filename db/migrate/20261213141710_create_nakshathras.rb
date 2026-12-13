class CreateNakshathras < ActiveRecord::Migration[8.1]
  def change
    create_table :nakshathras do |t|
      t.string :name_en
      t.string :name_ml

      t.timestamps
    end
  end
end
