class AddPoojaSettingReferenceInPoojaAndTemplePooja < ActiveRecord::Migration[8.1]
  def change
    add_reference :pooja_settings, :pooja, null: false, foreign_key: true
    add_reference :pooja_settings, :temple_pooja, foreign_key: true
  end
end
