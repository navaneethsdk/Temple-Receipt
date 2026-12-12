class CreateTemples < ActiveRecord::Migration[8.1]
  def change
    create_table :temples do |t|
      t.string :name
      t.string :subdomain, null: false, index: { unique: true }
      t.string :status, null: false, default: "active"

      t.timestamps
    end
  end
end
