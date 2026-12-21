RSpec.describe "StringCalculator" do
  describe "#add" do
    it "returns 0 when the input is an empty string" do
      calculator = StringCalculator.new

      expect(calculator.add("")).to eq(0)
    end
  end
end
