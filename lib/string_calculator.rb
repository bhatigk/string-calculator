class StringCalculator
	def add(numbers)
		return 0 if numbers.empty?

		delimiter, numbers = extract_delimiter(numbers)
		parsed_numbers = numbers.split(delimiter).map(&:to_i)

		validate_negatives!(parsed_numbers)

		parsed_numbers.reject { |number| number > 1000 }.sum
	end

	private

	def extract_delimiter(numbers)
		default_delimiter = /,|\n/

		return [default_delimiter, numbers] unless numbers.start_with?("//")

		delimiter_line, numbers = numbers.split("\n", 2)
		delimiter_definition = delimiter_line[2..]


		delimiters =
			if delimiter_definition.start_with?("[")
				delimiter_definition.scan(/\[(.*?)\]/).flatten
			else
				[delimiter_definition]
			end

		[Regexp.union(delimiters), numbers]
	end

	def validate_negatives!(numbers)
		negatives = numbers.select(&:negative?)
		return if negatives.empty?

		raise ArgumentError, "negatives not allowed: #{negatives.join(', ')}"
	end
end
