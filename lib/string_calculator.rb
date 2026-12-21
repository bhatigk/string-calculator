
class StringCalculator
  def add(numbers)
    return 0 if numbers.empty?

    delimiter, numbers = extract_delimiter(numbers)
    parsed_numbers = numbers.split(delimiter).map(&:to_i)

    negatives = parsed_numbers.select(&:negative?)

    if negatives.any?
      raise ArgumentError, "negatives not allowed: #{negatives.join(', ')}"
    end

    parsed_numbers.select{|num| num <= 1000}.sum
  end

  private


	def extract_delimiter(numbers)
		default_delimiter = /,|\n/

		if numbers.start_with?("//")
			delimiter, numbers = numbers.split("\n", 2)

			if delimiter.start_with?("//[")
				delimiter = delimiter.match(/\[(.*?)\]/)[1]
			else
				delimiter = delimiter[2..]
			end

			[Regexp.new(Regexp.escape(delimiter)), numbers]
		else
			[default_delimiter, numbers]
		end
	end
end
