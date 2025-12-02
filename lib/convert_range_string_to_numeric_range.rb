class ConvertRangeStringToNumericRange
  attr_reader :range_string

  def initialize(range_string)
    @range_string = range_string
  end

  def range
    first, last = range_string.split("-").map(&:to_i)

    first..last
  end
end
