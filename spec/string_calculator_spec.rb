RSpec.describe "StringCalculator" do
  describe "#add" do
    it "returns 0 when the input is an empty string" do
      calculator = StringCalculator.new

      expect(calculator.add("")).to eq(0)
    end

    it "returns the number when only one number is provided" do
			calculator = StringCalculator.new

			expect(calculator.add("1")).to eq(1)
    end

		it "returns the sum of two comma-separated numbers" do
			calculator = StringCalculator.new

			expect(calculator.add("1,5")).to eq(6)
		end
  end
end
