require_relative "lib/bad_id_counter"
require_relative "lib/bad_id_detector"
require_relative "lib/bad_ids_in_range_detector"
require_relative "lib/convert_range_string_to_numeric_range"

input = File.read("input.txt")
puts BadIdCounter.new(input).count
