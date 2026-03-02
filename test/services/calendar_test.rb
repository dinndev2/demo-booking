require "test_helper"

class CalendarTest < ActiveSupport::TestCase
  test "starts immediately when the month opens on monday" do
    days = Calendar.call(2021, 2)

    assert_equal (1..28).to_a, days
  end

  test "adds six leading blanks when the month opens on sunday" do
    days = Calendar.call(2024, 9)

    assert_equal [nil, nil, nil, nil, nil, nil, 1], days.first(7)
  end

  test "adds trailing blanks to complete the final week" do
    days = Calendar.call(2024, 1)

    assert_equal [29, 30, 31, nil, nil, nil, nil], days.last(7)
  end
end
