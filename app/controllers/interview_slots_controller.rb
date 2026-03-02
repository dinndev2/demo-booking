class InterviewSlotsController < ApplicationController
  def new
    @interview_request = InterviewRequest.first
    @interview_slot = InterviewSlot.new
    @day = params[:day]
  end

  def create
    interview_slot = InterviewSlot.new(interview_slot_params)
    day = params[:day]
    if interview_slot.save
      respond_to do |format|
        format.html { redirect_to rooth_path }
        format.turbo_stream { render turbo_stream: turbo_stream.replace("day-#{day}", partial: "interview_slots/tile", locals: { day: day }) }
      end
    end
  end

  private
  def interview_slot_params
    params.expect(interview_slot: [:interview_request_id, start_at, end_at])
  end
end
