class ConvertRangeStringToNumericRange
  attr_reader :string_range

  def initialize(string_range)
    @string_range = string_range
  end

  def range
    first, last = string_range.split("-").map(&:to_i)

    first..last
  end
end
