class CreateStudents < ActiveRecord::Migration[8.0]
  def change
    create_table :students do |t|
      t.string :name
      t.string :student_number

      t.timestamps
    end
    add_index :students, :student_number, unique: true
  end
end
