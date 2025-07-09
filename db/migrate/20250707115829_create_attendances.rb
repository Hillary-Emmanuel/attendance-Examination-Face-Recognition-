create_table "attendances", force: :cascade do |t|
  t.integer "student_id", null: false
  t.date "date"
  t.boolean "status"
  t.datetime "created_at", null: false
  t.datetime "updated_at", null: false
  t.integer "exam_id", null: false
  t.boolean "present"
  t.index ["exam_id"], name: "index_attendances_on_exam_id"
  t.index ["student_id"], name: "index_attendances_on_student_id"
end