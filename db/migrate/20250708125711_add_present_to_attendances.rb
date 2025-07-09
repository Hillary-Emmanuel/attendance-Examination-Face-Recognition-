class AddPresentToAttendances < ActiveRecord::Migration[8.0]
  def change
    add_column :attendances, :present, :boolean
  end
end
