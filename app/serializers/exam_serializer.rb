class ExamSerializer < ActiveModel::Serializer
  attributes :id, :subject, :start_time, :end_time
end
