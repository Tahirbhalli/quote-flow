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

ActiveRecord::Schema[8.1].define(version: 2026_04_24_102347) do
  create_table "quote_responses", force: :cascade do |t|
    t.text "contact_info"
    t.datetime "created_at", null: false
    t.integer "delivery_days", default: 7, null: false
    t.text "notes"
    t.decimal "price", precision: 10, scale: 2
    t.integer "quote_id", null: false
    t.string "supplier_email"
    t.string "supplier_name"
    t.datetime "updated_at", null: false
    t.index ["quote_id"], name: "index_quote_responses_on_quote_id"
  end

  create_table "quotes", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "customer_email"
    t.string "customer_name"
    t.string "customer_phone"
    t.text "delivery_location"
    t.text "material_description"
    t.integer "quantity"
    t.boolean "share_contact_info", default: false, null: false
    t.string "unit"
    t.datetime "updated_at", null: false
  end

  add_foreign_key "quote_responses", "quotes"
end
