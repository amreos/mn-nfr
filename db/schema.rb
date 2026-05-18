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

ActiveRecord::Schema[8.0].define(version: 2026_05_15_220445) do
  create_table "ad_rewards", force: :cascade do |t|
    t.integer "user_id", null: false
    t.string "ad_type", null: false
    t.string "reward_type", null: false
    t.integer "reward_amount", null: false
    t.datetime "watched_at", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_ad_rewards_on_user_id"
  end

  create_table "building_types", force: :cascade do |t|
    t.string "name"
    t.string "category"
    t.integer "cost_gold"
    t.integer "cost_wood"
    t.integer "cost_metal"
    t.integer "revenue_gold_per_hour"
    t.integer "production_wood_per_hour"
    t.integer "production_metal_per_hour"
    t.integer "population_capacity"
    t.integer "happiness_effect"
    t.integer "max_level"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_building_types_on_name", unique: true
  end

  create_table "buildings", force: :cascade do |t|
    t.integer "city_id", null: false
    t.integer "building_type_id", null: false
    t.integer "level"
    t.integer "x_coordinate"
    t.integer "y_coordinate"
    t.datetime "last_collected_at"
    t.datetime "construction_finishes_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["building_type_id"], name: "index_buildings_on_building_type_id"
    t.index ["city_id"], name: "index_buildings_on_city_id"
  end

  create_table "cities", force: :cascade do |t|
    t.integer "user_id", null: false
    t.string "name"
    t.integer "level"
    t.integer "population"
    t.integer "happiness"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.datetime "last_growth_calculated_at"
    t.integer "game_speed_multiplier", default: 1, null: false
    t.index ["user_id"], name: "index_cities_on_user_id"
  end

  create_table "currencies", force: :cascade do |t|
    t.integer "user_id", null: false
    t.string "currency_type"
    t.integer "amount"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_currencies_on_user_id"
  end

  create_table "leaderboard_entries", force: :cascade do |t|
    t.integer "user_id", null: false
    t.string "leaderboard_name", null: false
    t.bigint "score", default: 0, null: false
    t.datetime "last_updated_at", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["leaderboard_name", "score"], name: "index_leaderboard_entries_on_leaderboard_name_and_score"
    t.index ["user_id", "leaderboard_name"], name: "index_leaderboard_entries_on_user_id_and_leaderboard_name", unique: true
    t.index ["user_id"], name: "index_leaderboard_entries_on_user_id"
  end

  create_table "resources", force: :cascade do |t|
    t.integer "user_id", null: false
    t.string "resource_type"
    t.integer "amount"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_resources_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "username"
    t.string "email"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.string "jti", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["jti"], name: "index_users_on_jti", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
    t.index ["username"], name: "index_users_on_username", unique: true
  end

  add_foreign_key "ad_rewards", "users"
  add_foreign_key "buildings", "building_types"
  add_foreign_key "buildings", "cities"
  add_foreign_key "cities", "users"
  add_foreign_key "currencies", "users"
  add_foreign_key "leaderboard_entries", "users"
  add_foreign_key "resources", "users"
end
