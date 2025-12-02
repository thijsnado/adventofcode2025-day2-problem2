require "spec_helper"
require "convert_range_string_to_numeric_range"

RSpec.describe ConvertRangeStringToNumericRange do
  describe "#range" do
    it "converts a string range like 3-7 to 3..7" do
      expect(described_class.new("3-7").range).to eq(3..7)
    end
  end
end
