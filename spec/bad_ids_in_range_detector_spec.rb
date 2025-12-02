require "spec_helper"
require "bad_ids_in_range_detector"

RSpec.describe BadIdsInRangeDetector do
  describe "#bad_ids" do
    it "returns an array of all bad ids given a rangs" do
      expect(described_class.new(11..22).bad_ids).to eq([11, 22])
    end
  end
end
