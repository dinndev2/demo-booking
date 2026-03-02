class InterviewsController < ApplicationController
  def index
    @calendar_arr = Calendar.call(Date.current.year, Date.current.month)
    @interview_request = InterviewRequest.first
  end
end
