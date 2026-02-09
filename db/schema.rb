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

ActiveRecord::Schema[8.1].define(version: 2026_02_09_082026) do
  create_table "protocols", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description", null: false
    t.string "name", null: false
    t.integer "rfc_count", default: 0, null: false
    t.string "slug", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_protocols_on_name", unique: true
    t.index ["slug"], name: "index_protocols_on_slug", unique: true
  end

  create_table "rfcs", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.integer "number", null: false
    t.integer "protocol_id", null: false
    t.string "status", null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.integer "year", null: false
    t.index ["number"], name: "index_rfcs_on_number", unique: true
    t.index ["protocol_id", "number"], name: "index_rfcs_on_protocol_id_and_number"
    t.index ["protocol_id"], name: "index_rfcs_on_protocol_id"
    t.index ["year"], name: "index_rfcs_on_year"
  end

  add_foreign_key "rfcs", "protocols"
end
