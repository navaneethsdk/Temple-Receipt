class AddUniqueIndicesToPoojaSettings < ActiveRecord::Migration[8.1]
  def up
    remove_foreign_key :pooja_settings, :poojas, if_exists: true
    remove_foreign_key :pooja_settings, :temple_poojas, if_exists: true
    remove_index :pooja_settings, :pooja_id, if_exists: true
    remove_index :pooja_settings, :temple_pooja_id, if_exists: true

    add_index :pooja_settings, :pooja_id, if_not_exists: true
    add_index :pooja_settings, :temple_pooja_id, unique: true, if_not_exists: true

    add_column :pooja_settings, :default_for_pooja_id, :virtual,
      type: :bigint,
      as: "IF(temple_pooja_id IS NULL, pooja_id, NULL)",
      stored: true,
      if_not_exists: true
    add_index :pooja_settings, :default_for_pooja_id, unique: true, if_not_exists: true

    add_foreign_key :pooja_settings, :poojas, if_not_exists: true
    add_foreign_key :pooja_settings, :temple_poojas, if_not_exists: true
  end

  def down
    remove_foreign_key :pooja_settings, :poojas
    remove_foreign_key :pooja_settings, :temple_poojas
    remove_index :pooja_settings, :default_for_pooja_id
    remove_column :pooja_settings, :default_for_pooja_id
    remove_index :pooja_settings, :temple_pooja_id
    remove_index :pooja_settings, :pooja_id

    add_index :pooja_settings, :pooja_id
    add_index :pooja_settings, :temple_pooja_id
    add_foreign_key :pooja_settings, :poojas
    add_foreign_key :pooja_settings, :temple_poojas
  end
end
