# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_12_20_064007) do
  create_table "nakshathras", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "name_en"
    t.string "name_ml"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "pooja_settings", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.boolean "name_required"
    t.boolean "nakshathra_required"
    t.boolean "allow_multiple_names"
    t.boolean "allow_quantity"
    t.boolean "allow_future_booking"
    t.boolean "active"
    t.integer "max_names"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "pooja_id", null: false
    t.bigint "temple_pooja_id"
    t.virtual "default_for_pooja_id", type: :bigint, as: "if((`temple_pooja_id` is null),`pooja_id`,NULL)", stored: true
    t.index ["default_for_pooja_id"], name: "index_pooja_settings_on_default_for_pooja_id", unique: true
    t.index ["pooja_id"], name: "index_pooja_settings_on_pooja_id"
    t.index ["temple_pooja_id"], name: "index_pooja_settings_on_temple_pooja_id", unique: true
  end

  create_table "poojas", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "name_ml", null: false
    t.string "name_en", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "sessions", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "ip_address"
    t.string "user_agent"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_sessions_on_user_id"
  end

  create_table "temple_poojas", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.bigint "temple_id", null: false
    t.bigint "pooja_id", null: false
    t.integer "price"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["pooja_id", "temple_id"], name: "index_temple_poojas_on_pooja_id_and_temple_id", unique: true
    t.index ["pooja_id"], name: "index_temple_poojas_on_pooja_id"
    t.index ["temple_id"], name: "index_temple_poojas_on_temple_id"
  end

  create_table "temples", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "name"
    t.string "subdomain", null: false
    t.string "status", default: "active", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["subdomain"], name: "index_temples_on_subdomain", unique: true
  end

  create_table "users", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "email_address", null: false
    t.string "password_digest", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "temple_id", null: false
    t.string "role", default: "counter_staff", null: false
    t.index ["email_address", "temple_id"], name: "index_users_on_email_address_and_temple_id", unique: true
    t.index ["temple_id"], name: "index_users_on_temple_id"
  end

  add_foreign_key "pooja_settings", "poojas"
  add_foreign_key "pooja_settings", "temple_poojas"
  add_foreign_key "sessions", "users"
  add_foreign_key "temple_poojas", "poojas"
  add_foreign_key "temple_poojas", "temples"
  add_foreign_key "users", "temples"
end
