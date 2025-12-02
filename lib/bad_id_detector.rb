class BadIdDetector
  attr_reader :number

  def initialize(number)
    @number = number
  end

  def bad?
    number_as_chars = number.to_s.chars
    if number_as_chars.count % 2 == 0
      half_count = number_as_chars.count / 2
      number_as_chars[0..(half_count - 1)] == number_as_chars[half_count..-1]
    else
      false
    end
  end
end
