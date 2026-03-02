module InterviewSlotHelper

  def current_day?(day)
    return false if day.nil?
    Date.current.day == day
  end
end
