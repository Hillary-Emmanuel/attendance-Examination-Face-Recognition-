module Api
  module V1
    class AttendancesController < ApplicationController
      before_action :authenticate_user!
      before_action :set_attendance, only: [:show, :update]

      # GET /api/v1/attendances
      def index
        if current_user.admin?
          @attendances = Attendance.all
        else
          @attendances = current_user.student.attendances
        end
        render json: @attendances
      end

      # GET /api/v1/attendances/:id
      def show
        render json: @attendance
      end

      # POST /api/v1/attendances
      def create
        return head :unauthorized unless current_user.admin?

        @attendance = Attendance.new(attendance_params)
        if @attendance.save
          render json: @attendance, status: :created
        else
          render json: @attendance.errors, status: :unprocessable_entity
        end
      end

      # PATCH /api/v1/attendances/:id
      def update
        if current_user.admin? || @attendance.student.user == current_user
          if @attendance.update(attendance_params)
            render json: @attendance
          else
            render json: @attendance.errors, status: :unprocessable_entity
          end
        else
          head :forbidden
        end
      end

      # POST /api/v1/attendances/mark
      def mark
        student = current_user.student
        return head :unauthorized unless student

        exam = Exam.find_by(id: params[:exam_id])
        return render json: { error: "Exam not found" }, status: :not_found unless exam

        attendance = Attendance.find_or_initialize_by(student: student, exam: exam, date: Date.today)
        attendance.status = true

        if attendance.save
          render json: attendance, status: :ok
        else
          render json: attendance.errors, status: :unprocessable_entity
        end
      end

      # GET /api/v1/attendances/today
      def today
        student = current_user.student
        return head :unauthorized unless student

        attendances = student.attendances.where(date: Date.today)
        render json: attendances
      end

      private

      def set_attendance
        @attendance = Attendance.find(params[:id])
      end

      def attendance_params
        params.require(:attendance).permit(:student_id, :exam_id, :date, :status)
      end
    end
  end
end
