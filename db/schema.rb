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

ActiveRecord::Schema[8.0].define(version: 2025_04_17_225004) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "customers", force: :cascade do |t|
    t.string "name"
    t.string "payment_method_type"
    t.integer "due_day"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "invoices", force: :cascade do |t|
    t.date "due_date"
    t.boolean "paid"
    t.datetime "paid_at"
    t.bigint "customer_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["customer_id"], name: "index_invoices_on_customer_id"
  end

  create_table "payment_attempts", force: :cascade do |t|
    t.integer "status", default: 0, null: false
    t.string "payment_method"
    t.text "error_message"
    t.datetime "attempted_at", null: true
    t.bigint "invoice_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["attempted_at"], name: "index_payment_attempts_on_attempted_at"
    t.index ["invoice_id"], name: "index_payment_attempts_on_invoice_id"
    t.index ["payment_method"], name: "index_payment_attempts_on_payment_method"
    t.index ["status"], name: "index_payment_attempts_on_status"
  end

  add_foreign_key "invoices", "customers"
  add_foreign_key "payment_attempts", "invoices"
end
