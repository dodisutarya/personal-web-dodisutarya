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

ActiveRecord::Schema[8.1].define(version: 2026_02_11_130007) do
  create_table "admin_users", charset: "utf8mb4", collation: "utf8mb4_general_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.string "password_digest", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_admin_users_on_email", unique: true
  end

  create_table "contacts", charset: "utf8mb4", collation: "utf8mb4_general_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.text "message", null: false
    t.string "name", null: false
    t.boolean "read", default: false
    t.string "subject"
    t.datetime "updated_at", null: false
    t.index ["read"], name: "index_contacts_on_read"
  end

  create_table "educations", charset: "utf8mb4", collation: "utf8mb4_general_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "degree"
    t.text "description"
    t.date "end_date"
    t.string "field"
    t.string "institution", null: false
    t.integer "position", default: 0
    t.date "start_date"
    t.datetime "updated_at", null: false
    t.index ["position"], name: "index_educations_on_position"
  end

  create_table "experiences", charset: "utf8mb4", collation: "utf8mb4_general_ci", force: :cascade do |t|
    t.string "company", null: false
    t.datetime "created_at", null: false
    t.boolean "current", default: false
    t.text "description"
    t.date "end_date"
    t.integer "position", default: 0
    t.string "role", null: false
    t.date "start_date", null: false
    t.datetime "updated_at", null: false
    t.index ["position"], name: "index_experiences_on_position"
  end

  create_table "profiles", charset: "utf8mb4", collation: "utf8mb4_general_ci", force: :cascade do |t|
    t.string "avatar_url"
    t.text "bio"
    t.datetime "created_at", null: false
    t.string "email"
    t.string "github_url"
    t.string "linkedin_url"
    t.string "location"
    t.string "name", null: false
    t.string "phone"
    t.string "title"
    t.datetime "updated_at", null: false
  end

  create_table "projects", charset: "utf8mb4", collation: "utf8mb4_general_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.boolean "featured", default: false
    t.string "image_url"
    t.string "live_url"
    t.integer "position", default: 0
    t.string "source_url"
    t.string "technologies"
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.index ["featured"], name: "index_projects_on_featured"
    t.index ["position"], name: "index_projects_on_position"
  end

  create_table "skills", charset: "utf8mb4", collation: "utf8mb4_general_ci", force: :cascade do |t|
    t.string "category"
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.integer "position", default: 0
    t.integer "proficiency", default: 50
    t.datetime "updated_at", null: false
    t.index ["category"], name: "index_skills_on_category"
    t.index ["position"], name: "index_skills_on_position"
  end
end
