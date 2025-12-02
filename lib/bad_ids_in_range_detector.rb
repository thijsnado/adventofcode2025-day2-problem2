class BadIdsInRangeDetector
  attr_reader :range

  def initialize(range)
    @range = range
  end

  def bad_ids
    range.select do |id|
      BadIdDetector.new(id).bad?
    end
  end
end
