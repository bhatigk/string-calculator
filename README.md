# String Calculator – TDD Kata

A Ruby implementation of the String Calculator Kata, developed using Test-Driven Development (TDD) and RSpec.

## Requirements

- Ruby
- Bundler
- RSpec

## Setup

Clone the repository:

```bash
git clone <repository-url>
cd string-calculator
```

Install dependencies:

```bash
bundle install
```

## Run Tests

Execute the complete test suite:

```bash
bundle exec rspec
```

## Features

- Supports empty, single, and multiple numbers.
- Supports comma and newline separators.
- Supports custom delimiters.
- Supports multi-character delimiters.
- Supports multiple custom delimiters.
- Handles regex-special-character delimiters.
- Raises an exception when negative numbers are provided.
- Reports all negative numbers in the exception message.
- Ignores numbers greater than 1000.

## Usage

```ruby
require_relative "lib/string_calculator"

calculator = StringCalculator.new

calculator.add("")
# => 0

calculator.add("1,2,3")
# => 6

calculator.add("1\n2,3")
# => 6

calculator.add("//;\n1;2")
# => 3

calculator.add("//[***]\n1***2***3")
# => 6

calculator.add("//[*][%]\n1*2%3")
# => 6
```

## Exception Handling

```ruby
calculator.add("1,-2,-4")

# ArgumentError:
# negatives not allowed: -2, -4
```

## Implementation Approach

The project follows the Red-Green-Refactor TDD cycle:

1. Write a failing test.
2. Implement the simplest solution.
3. Refactor while keeping all tests passing.

Delimiter extraction, number parsing, negative validation, and summation are handled through focused methods and straightforward Ruby functionality.

## Testing

RSpec is used to verify the calculator's behavior, including individual requirements and combinations of supported features.
