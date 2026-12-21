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

		it "handles an unknown amount of numbers" do
			calculator = StringCalculator.new

			expect(calculator.add("1,2,3,4,5")).to eq(15)
		end

		it "handles multiple numbers including zero" do
			calculator = StringCalculator.new

			expect(calculator.add("0,5,10,15")).to eq(30)
		end

		it "handles newlines between numbers" do
			calculator = StringCalculator.new

			expect(calculator.add("1\n2")).to eq(3)
		end

		it "handles commas and newlines together" do
			calculator = StringCalculator.new

			expect(calculator.add("1\n2,3")).to eq(6)
		end

		it "handles multiple newlines between numbers" do
			calculator = StringCalculator.new

			expect(calculator.add("1\n2\n3\n4")).to eq(10)
		end

		it "supports a custom delimiter" do
			calculator = StringCalculator.new

			expect(calculator.add("//;\n1;2")).to eq(3)
		end

		it "supports another custom delimiter" do
			calculator = StringCalculator.new

			expect(calculator.add("//#\n1#2#3")).to eq(6)
		end

		it "continues supporting default delimiters without custom delimiter" do
			calculator = StringCalculator.new

			expect(calculator.add("1,2\n3")).to eq(6)
		end

		it "raises an exception when a negative number is provided" do
			calculator = StringCalculator.new

			expect {
				calculator.add("1,-2")
			}.to raise_error(ArgumentError, /negatives not allowed: -2/)
		end

		it "includes all negative numbers in the exception message" do
			calculator = StringCalculator.new

			expect {
				calculator.add("1,-2,-4")
			}.to raise_error(ArgumentError, /negatives not allowed: -2, -4/)
		end

		it "raises an exception for a single negative number" do
			calculator = StringCalculator.new

			expect {
				calculator.add("-5")
			}.to raise_error(ArgumentError, /negatives not allowed: -5/)
		end

		it "ignores numbers greater than 1000" do
			expect(StringCalculator.new.add("2,1001")).to eq(2)
		end

		it "includes 1000 in the calculation" do
			expect(StringCalculator.new.add("1000,2")).to eq(1002)
		end

		it "returns zero when all numbers are greater than 1000" do
			expect(StringCalculator.new.add("1001,1002")).to eq(0)
		end

		it "ignores numbers greater than 1000 with other numbers" do
			expect(StringCalculator.new.add("1,2,1000,1001")).to eq(1003)
		end

		it "supports a delimiter of multiple characters" do
			expect(StringCalculator.new.add("//[***]\n1***2***3")).to eq(6)
		end

		it "supports another multi-character delimiter" do
			expect(StringCalculator.new.add("//[###]\n1###2###3")).to eq(6)
		end

		it "supports special characters as delimiters" do
			expect(StringCalculator.new.add("//[.]\n1.2.3")).to eq(6)
		end

		it "supports multiple custom delimiters" do
			expect(StringCalculator.new.add("//[*][%]\n1*2%3")).to eq(6)
		end

		it "supports multiple custom delimiters with repeated separators" do
			expect(StringCalculator.new.add("//[*][%]\n1*2%3*4")).to eq(10)
		end

		it "continues supporting single custom delimiters" do
			expect(StringCalculator.new.add("//[***]\n1***2***3")).to eq(6)
		end

		it "supports multiple delimiters with different lengths" do
			expect(StringCalculator.new.add("//[**][%%]\n1**2%%3")).to eq(6)
		end

		it "supports multiple delimiters with special characters" do
			expect(StringCalculator.new.add("//[***][##]\n1***2##3")).to eq(6)
		end

		it "supports multiple delimiters with numbers greater than 1000" do
			expect(StringCalculator.new.add("//[**][%%]\n1**1001%%3")).to eq(4)
		end

		it "rejects negative numbers with custom delimiters" do
			expect {
				StringCalculator.new.add("//[***]\n1***-2***-3")
			}.to raise_error(
				ArgumentError,
				"negatives not allowed: -2, -3"
			)
		end

		it "rejects negative numbers even when positive numbers exceed 1000" do
			expect {
				StringCalculator.new.add("1001,-2")
			}.to raise_error(ArgumentError, "negatives not allowed: -2")
		end

		it "handles multiple regex-special-character delimiters" do
			expect(StringCalculator.new.add("//[.][*]\n1.2*3")).to eq(6)
		end
  end
end
