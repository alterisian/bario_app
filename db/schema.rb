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

ActiveRecord::Schema[8.0].define(version: 2025_12_27_200821) do
  create_table "stops", force: :cascade do |t|
    t.string "id_parada"
    t.integer "id_nucleo"
    t.string "id_zona"
    t.string "nombre"
    t.float "latitud"
    t.float "longitud"
    t.integer "id_municipio"
    t.string "municipio"
    t.string "nucleo"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end
end
