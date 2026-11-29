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

ActiveRecord::Schema[7.1].define(version: 2026_11_29_105632) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  # Custom types defined in this database.
  # Note that some types may not work with other database engines. Be careful if changing database.
  create_enum "inventory_visibility", ["public", "private"]

  create_table "categories", force: :cascade do |t|
    t.string "title", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["title"], name: "index_categories_on_title", unique: true
  end

  create_table "field_values", force: :cascade do |t|
    t.text "value"
    t.bigint "field_id", null: false
    t.bigint "item_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["field_id", "item_id"], name: "index_field_values_on_field_id_and_item_id", unique: true
    t.index ["field_id"], name: "index_field_values_on_field_id"
    t.index ["item_id"], name: "index_field_values_on_item_id"
  end

  create_table "fields", force: :cascade do |t|
    t.string "title", null: false
    t.text "description"
    t.boolean "is_displayed", default: true, null: false
    t.integer "field_type", default: 0, null: false
    t.bigint "inventory_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "position"
    t.index ["inventory_id", "position"], name: "index_fields_on_inventory_id_and_position", unique: true
    t.index ["inventory_id"], name: "index_fields_on_inventory_id"
    t.index ["title"], name: "index_fields_on_title", unique: true
  end

  create_table "inventories", force: :cascade do |t|
    t.string "title", null: false
    t.text "description"
    t.enum "visibility", default: "private", null: false, enum_type: "inventory_visibility"
    t.bigint "category_id"
    t.bigint "author_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["author_id"], name: "index_inventories_on_author_id"
    t.index ["category_id"], name: "index_inventories_on_category_id"
  end

  create_table "inventory_tags", force: :cascade do |t|
    t.bigint "inventory_id", null: false
    t.bigint "tag_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["inventory_id", "tag_id"], name: "index_inventory_tags_on_inventory_id_and_tag_id", unique: true
    t.index ["inventory_id"], name: "index_inventory_tags_on_inventory_id"
    t.index ["tag_id"], name: "index_inventory_tags_on_tag_id"
  end

  create_table "items", force: :cascade do |t|
    t.bigint "inventory_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["inventory_id"], name: "index_items_on_inventory_id"
  end

  create_table "tags", force: :cascade do |t|
    t.string "title", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["title"], name: "index_tags_on_title", unique: true
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "admin", default: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "field_values", "fields"
  add_foreign_key "field_values", "items"
  add_foreign_key "fields", "inventories"
  add_foreign_key "inventories", "categories"
  add_foreign_key "inventories", "users", column: "author_id"
  add_foreign_key "inventory_tags", "inventories"
  add_foreign_key "inventory_tags", "tags"
  add_foreign_key "items", "inventories"
end
