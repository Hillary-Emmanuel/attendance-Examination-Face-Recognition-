class User < ApplicationRecord
  devise :database_authenticatable,
         :registerable,
         :recoverable,
         :rememberable,
         :validatable,
         :jwt_authenticatable,
         jwt_revocation_strategy: Devise::JWT::RevocationStrategies::Null

  has_one :student, dependent: :destroy

  # Set default role if new user
  after_initialize :set_default_role, if: :new_record?

  # Automatically create student profile after user creation if student
  after_create :create_student_profile, if: :student?

  def create_student_profile
    Student.create!(
      user: self,
      name: "Default Name",          # Optional: customize this later
      matric_number: "To Be Updated" # Should be updated by the student later
    )
  end

  def set_default_role
    self.role ||= "student"
  end

  def admin?
    role == "admin"
  end

  def student?
    role == "student"
  end
end
