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

ActiveRecord::Schema[8.0].define(version: 2026_02_27_220646) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "clients", force: :cascade do |t|
    t.string "name"
    t.string "email"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "contractors", force: :cascade do |t|
    t.string "name"
    t.string "email"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "interview_confirmations", force: :cascade do |t|
    t.bigint "interview_request_id", null: false
    t.bigint "interview_slot_id", null: false
    t.bigint "confirmed_by_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["confirmed_by_id"], name: "index_interview_confirmations_on_confirmed_by_id"
    t.index ["interview_request_id"], name: "index_interview_confirmations_on_interview_request_id"
    t.index ["interview_slot_id"], name: "index_interview_confirmations_on_interview_slot_id"
  end

  create_table "interview_preferences", force: :cascade do |t|
    t.bigint "interview_request_id", null: false
    t.bigint "interview_slot_id", null: false
    t.bigint "contractor_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["contractor_id", "interview_slot_id"], name: "idx_on_contractor_id_interview_slot_id_9c3c5c61d7", unique: true
    t.index ["contractor_id"], name: "index_interview_preferences_on_contractor_id"
    t.index ["interview_request_id", "contractor_id"], name: "idx_on_interview_request_id_contractor_id_c34d451dc0"
    t.index ["interview_request_id"], name: "index_interview_preferences_on_interview_request_id"
    t.index ["interview_slot_id"], name: "index_interview_preferences_on_interview_slot_id"
  end

  create_table "interview_requests", force: :cascade do |t|
    t.bigint "client_id", null: false
    t.bigint "contractor_id", null: false
    t.integer "status", default: 0
    t.string "timezone", default: "UTC"
    t.string "title"
    t.string "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["client_id", "contractor_id"], name: "index_interview_requests_on_client_id_and_contractor_id"
    t.index ["client_id"], name: "index_interview_requests_on_client_id"
    t.index ["contractor_id"], name: "index_interview_requests_on_contractor_id"
    t.index ["status"], name: "index_interview_requests_on_status"
  end

  create_table "interview_slots", force: :cascade do |t|
    t.bigint "interview_request_id", null: false
    t.datetime "start_at"
    t.datetime "end_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["interview_request_id", "start_at"], name: "index_interview_slots_on_interview_request_id_and_start_at"
    t.index ["interview_request_id"], name: "index_interview_slots_on_interview_request_id"
  end

  add_foreign_key "interview_confirmations", "clients", column: "confirmed_by_id"
  add_foreign_key "interview_confirmations", "interview_requests"
  add_foreign_key "interview_confirmations", "interview_slots"
  add_foreign_key "interview_preferences", "contractors"
  add_foreign_key "interview_preferences", "interview_requests"
  add_foreign_key "interview_preferences", "interview_slots"
  add_foreign_key "interview_requests", "clients"
  add_foreign_key "interview_requests", "contractors"
end
