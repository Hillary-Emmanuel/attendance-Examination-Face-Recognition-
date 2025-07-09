class RemovePresentFromAttendances < ActiveRecord::Migration[8.0]
  def change
    remove_column :attendances, :present, :boolean
  end
end
