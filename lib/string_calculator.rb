class StringCalculator
  def add(numbers)
    return 0 if numbers.empty?

		delimiter, numbers = extract_delimiter(numbers)

		numbers.split(/[#{delimiter} \n]/).sum(&:to_i)
	end

	private

  def extract_delimiter(numbers)
		delimiter = ","

		# If the input string starts with "//", it indicates a custom delimiter is specified
    default_delimiter = /,|\n/

    if numbers.start_with?("//")
      delimiter, numbers = numbers.split("\n", 2)
      delimiter = Regexp.escape(delimiter[2..])

			[Regexp.new(delimiter), numbers]
    else
      [default_delimiter, numbers]
    end
	end
end
