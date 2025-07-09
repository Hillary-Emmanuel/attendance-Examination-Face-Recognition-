module Api::V1
  class AttendancesController < ApplicationController
    def index
      render json: Attendance.all
    end

    def show
      render json: Attendance.find(params[:id])
    end

    def today
      render json: Attendance.where(date: Date.current)
    end

    def mark
      student = Student.find_by(student_number: params[:student_number])
      if student && params[:recognized]
        attendance = Attendance.find_or_create_by(student: student, date: Date.current)
        attendance.update(status: true)
        render json: { success: true, student: student.name }
      else
        render json: { success: false }, status: :unprocessable_entity
      end
    end
  end
end
