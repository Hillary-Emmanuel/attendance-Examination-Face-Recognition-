class Attendance < ApplicationRecord
  belongs_to :student
  belongs_to :exam

  validates :date, presence: true
  validates :status, inclusion: { in: [true, false] }

  has_one_attached :captured_face
end
