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

ActiveRecord::Schema[8.1].define(version: 2026_06_11_171824) do
  create_table "animes", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "genre"
    t.text "notes"
    t.integer "rating"
    t.string "status"
    t.string "title"
    t.datetime "updated_at", null: false
  end

  create_table "character_traits", force: :cascade do |t|
    t.integer "character_id", null: false
    t.datetime "created_at", null: false
    t.integer "trait_id", null: false
    t.datetime "updated_at", null: false
    t.index ["character_id"], name: "index_character_traits_on_character_id"
    t.index ["trait_id"], name: "index_character_traits_on_trait_id"
  end

  create_table "characters", force: :cascade do |t|
    t.integer "anime_id", null: false
    t.datetime "created_at", null: false
    t.string "name"
    t.text "reason"
    t.datetime "updated_at", null: false
    t.index ["anime_id"], name: "index_characters_on_anime_id"
  end

  create_table "traits", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "updated_at", null: false
  end

  add_foreign_key "character_traits", "characters"
  add_foreign_key "character_traits", "traits"
  add_foreign_key "characters", "animes"
end
