class InterviewSlot < ApplicationRecord
  belongs_to :interview_request

  validates :notes, presence: true
end
