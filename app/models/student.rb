class Student < ApplicationRecord
  belongs_to :user
  has_many :attendances
  has_one_attached :face_image
  # has_many :exam

  validates :matric_number, :name, presence: true, uniqueness: true
end
