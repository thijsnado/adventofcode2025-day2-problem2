class BadIdDetector
  attr_reader :number

  def initialize(number)
    @number = number
  end

  def bad?
    number_as_chars = number.to_s.chars
    array_count = number_as_chars.count
    modulo = array_count / 2

    while modulo > 0
      chunked_array = number_as_chars
        .each
        .with_index
        .chunk_while do |number_with_index|
          index = number_with_index.last
          (index + 1) % modulo != 0
        end.map do |array|
          array.map do |number_with_index|
            number = number_with_index.first
            number
          end
        end

      all_unique = chunked_array.each.with_index.all? do |chunk, index|
        index == 0 ? true : chunk == chunked_array[index - 1]
      end

      return true if all_unique

      modulo -= 1
    end

    false
  end
end
