class InterviewPreference < ApplicationRecord
  belongs_to :interview_request
  belongs_to :interview_slot
  belongs_to :contractor
end
