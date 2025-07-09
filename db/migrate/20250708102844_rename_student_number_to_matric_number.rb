class RenameStudentNumberToMatricNumber < ActiveRecord::Migration[7.0]
  def change
    rename_column :students, :student_number, :matric_number
  end
end
