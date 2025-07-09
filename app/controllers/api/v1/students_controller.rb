module Api::V1
  class StudentsController < ApplicationController
    before_action :set_student, only: %i[show update destroy]

    def index
      render json: Student.all
    end

    def show
      render json: @student
    end

    def create
      student = Student.new(student_params)
      if student.save
        render json: student, status: :created
      else
        render json: { errors: student.errors.full_messages }, status: :unprocessable_entity
      end
    end

    def update
      if @student.update(student_params)
        render json: @student
      else
        render json: { errors: @student.errors.full_messages }, status: :unprocessable_entity
      end
    end

    def destroy
      @student.destroy
      head :no_content
    end

    private

    def set_student
      @student = Student.find(params[:id])
    end

    def student_params
      params.permit(:name, :student_number, :face_image)
    end
  end
end
