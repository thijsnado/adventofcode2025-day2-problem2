require "spec_helper"
require "bad_id_detector"

RSpec.describe BadIdDetector do
  describe "#bad?" do
    it "is true if both halves of number are the same" do
      expect(described_class.new(33)).to be_bad
      expect(described_class.new(3434)).to be_bad
      expect(described_class.new(123123)).to be_bad
    end

    it "is false if an odd number of digits" do
      expect(described_class.new(3)).not_to be_bad
      expect(described_class.new(343)).not_to be_bad
      expect(described_class.new(12312)).not_to be_bad
    end

    it "is false if halves of number are different" do
      expect(described_class.new(34)).not_to be_bad
      expect(described_class.new(3433)).not_to be_bad
      expect(described_class.new(123124)).not_to be_bad
    end
  end
end
