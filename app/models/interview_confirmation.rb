class InterviewConfirmation < ApplicationRecord
  belongs_to :interview_request
  belongs_to :interview_slot
  belongs_to :confirmed_by, class: 'client'
end
