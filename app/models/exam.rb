class Exam < ApplicationRecord
  has_many :attendances, dependent: :destroy
  has_many :students, through: :attendances

  validates :subject, :start_time, :end_time, presence: true

  # Optional: check if the exam is currently running
  def active?
    start_time <= Time.current && end_time >= Time.current
  end
end
