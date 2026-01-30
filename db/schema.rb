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

ActiveRecord::Schema[8.0].define(version: 2026_01_30_180102) do
  create_table "animal_photos", force: :cascade do |t|
    t.integer "animal_id", null: false
    t.string "url"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["animal_id"], name: "index_animal_photos_on_animal_id"
  end

  create_table "animals", force: :cascade do |t|
    t.integer "user_id", null: false
    t.string "name"
    t.string "animal_type"
    t.string "age"
    t.string "sex"
    t.string "size"
    t.text "description"
    t.string "state"
    t.string "municipality"
    t.boolean "archived", default: false, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_animals_on_user_id"
  end

  create_table "contact_links", force: :cascade do |t|
    t.integer "user_id", null: false
    t.string "platform"
    t.string "value"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_contact_links_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "name"
    t.string "email"
    t.string "profile_image"
    t.string "state"
    t.string "municipality"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  add_foreign_key "animal_photos", "animals"
  add_foreign_key "animals", "users"
  add_foreign_key "contact_links", "users"
end
