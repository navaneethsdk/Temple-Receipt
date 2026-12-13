# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

temple = Temple.create!(name: "Perumeenpuram Temple", subdomain: "perumeenpuram", status: "trial")

pooja1 = Pooja.create!(name_ml: "ഗണപതി ഹോമം", name_en: "Ganapathy Homam")
pooja2 = Pooja.create!(name_ml: "പുഷ്പാഞ്ജലി", name_en: "Pushpanjali")

ActsAsTenant.with_tenant(temple) do
  temple.users.create!(email_address: "admin@pmp.com", password: "welcome123", password_confirmation: "welcome123", role: "temple_admin")
  temple.users.create!(email_address: "counter_staff@pmp.com", password: "welcome123", password_confirmation: "welcome123", role: "counter_staff")

  temple.temple_poojas.create!(pooja: pooja1, price: 20)
  temple.temple_poojas.create!(pooja: pooja2, price: 10)
end
