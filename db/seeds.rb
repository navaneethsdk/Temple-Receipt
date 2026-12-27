# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

NAKSHATHRAS = [
  { name_en: "Aswathi", name_ml: "അശ്വതി" },
  { name_en: "Bharani", name_ml: "ഭരണി" },
  { name_en: "Karthika", name_ml: "കാർത്തിക" },
  { name_en: "Rohini", name_ml: "രോഹിണി" },
  { name_en: "Makayiram", name_ml: "മകയിരം" },
  { name_en: "Thiruvathira", name_ml: "തിരുവാതിര" },
  { name_en: "Punartham", name_ml: "പുണർതം" },
  { name_en: "Pooyam", name_ml: "പൂയം" },
  { name_en: "Ayilyam", name_ml: "ആയില്യം" },
  { name_en: "Makam", name_ml: "മകം" },
  { name_en: "Pooram", name_ml: "പൂരം" },
  { name_en: "Uthram", name_ml: "ഉത്രം" },
  { name_en: "Atham", name_ml: "അത്തം" },
  { name_en: "Chithira", name_ml: "ചിത്തിര" },
  { name_en: "Chothi", name_ml: "ചോതി" },
  { name_en: "Vishakham", name_ml: "വിശാഖം" },
  { name_en: "Anizham", name_ml: "അനിഴം" },
  { name_en: "Thrikketta", name_ml: "തൃക്കേട്ട" },
  { name_en: "Moolam", name_ml: "മൂലം" },
  { name_en: "Pooradam", name_ml: "പൂരാടം" },
  { name_en: "Uthradam", name_ml: "ഉത്രാടം" },
  { name_en: "Thiruvonam", name_ml: "തിരുവോണം" },
  { name_en: "Avittam", name_ml: "അവിട്ടം" },
  { name_en: "Chathayam", name_ml: "ചതയം" },
  { name_en: "Pururuttathi", name_ml: "പൂരുരുട്ടാതി" },
  { name_en: "Uthrittathi", name_ml: "ഉത്രട്ടാതി" },
  { name_en: "Revathi", name_ml: "രേവതി" }
].freeze


NAKSHATHRAS.each do |nakshathra|
  Nakshathra.find_or_create_by!(nakshathra)
end

temple = Temple.create!(name: "Perumeenpuram Temple", subdomain: "perumeenpuram", status: "trial")

pooja1 = Pooja.create!(name_ml: "ഗണപതി ഹോമം", name_en: "Ganapathy Homam", pooja_setting_attributes: { name_required: true, nakshathra_required: true, allow_multiple_names: true, allow_quantity: true, allow_future_booking: true, active: true, max_names: 10 })
pooja2 = Pooja.create!(name_ml: "പുഷ്പാഞ്ജലി", name_en: "Pushpanjali", pooja_setting_attributes: { name_required: true, nakshathra_required: true, allow_multiple_names: true, allow_quantity: true, allow_future_booking: true, active: true, max_names: 10 })
# Pooja.create!(name_ml: "മൃത്യുഞ്ജയ ഹോമം", name_en: "Mrithyunjaya homam", pooja_setting_attributes: { name_required: true, nakshathra_required: true, allow_multiple_names: true, allow_quantity: true, allow_future_booking: true, active: true, max_names: 10 })

ActsAsTenant.with_tenant(temple) do
  temple.users.create!(email_address: "admin@pmp.com", password: "welcome123", password_confirmation: "welcome123", role: "temple_admin")
  temple.users.create!(email_address: "counter_staff@pmp.com", password: "welcome123", password_confirmation: "welcome123", role: "counter_staff")

  temple.temple_poojas.create!(pooja: pooja1, price: 20, pooja_setting_attributes: { allow_quantity: false, pooja: pooja1 })
  temple.temple_poojas.create!(pooja: pooja2, price: 10)
end
