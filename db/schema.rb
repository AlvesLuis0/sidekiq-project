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

ActiveRecord::Schema[8.0].define(version: 2025_06_28_233117) do
  create_table "monitored_applications", force: :cascade do |t|
    t.string "name"
    t.string "url"
    t.string "http_method"
    t.string "email"
  end

  create_table "monitorings", force: :cascade do |t|
    t.integer "monitored_application_id"
    t.string "http_status"
    t.integer "response_time_ms"
    t.integer "status"
    t.datetime "timestamp"
    t.index ["monitored_application_id"], name: "index_monitorings_on_monitored_application_id"
  end

  add_foreign_key "monitorings", "monitored_applications"
end
