class CreatePoojaSettings < ActiveRecord::Migration[8.1]
  def change
    create_table :pooja_settings do |t|
      t.boolean :name_required
      t.boolean :nakshathra_required
      t.boolean :allow_multiple_names
      t.boolean :allow_quantity
      t.boolean :allow_future_booking
      t.boolean :active
      t.integer :max_names
      
      t.timestamps
    end
  end
end
