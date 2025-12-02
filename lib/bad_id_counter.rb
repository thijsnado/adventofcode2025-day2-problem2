class BadIdCounter
  attr_reader :ranges_string

  def initialize(ranges_string)
    @ranges_string = ranges_string
  end

  def count
    ranges_string.split(",").map do |range_string|
      range = ConvertRangeStringToNumericRange.new(range_string).range
      BadIdsInRangeDetector.new(range).bad_ids
    end.flatten.sum
  end
end
