class Calendar
  def initialize(year, month)
    @month = month
    @year = year
  end

  def self.call(*args, &block)
    new(*args, &block).call
  end

  def call
    date = Date.new(@year, @month, 1)
    end_of_month = Date.new(@year, @month, -1)
    leading_empty_days = date.cwday - 1
    trailing_empty_days = 7 - end_of_month.cwday
    days_in_month = end_of_month.day

    days = Array.new(leading_empty_days)
    days.concat((1..days_in_month).to_a)
    days.concat(Array.new(trailing_empty_days))
    days
  end
end
