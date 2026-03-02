class Contractor < ApplicationRecord
  has_many :interview_preferences
  has_many :interview_requests
end
