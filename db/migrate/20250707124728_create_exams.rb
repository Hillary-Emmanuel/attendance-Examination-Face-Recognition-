class CreateExams < ActiveRecord::Migration[8.0]
  def change
    create_table :exams do |t|
      t.string :subject
      t.datetime :start_time
      t.datetime :end_time

      t.timestamps
    end
  end
end
