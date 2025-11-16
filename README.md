# String Calculator TDD Kata

This is a Ruby implementation of the String Calculator TDD Kata following Test-Driven Development principles.

## Project Structure

```
TddStringCalculator/
├── string_calculator.rb          # Main implementation
├── spec/
│   └── string_calculator_spec.rb # Test specifications
├── Gemfile                        # Ruby dependencies
├── Gemfile.lock                   # Locked dependency versions
└── README.md                      # This file
```

## Requirements

- Ruby 3.1.6 or higher
- Bundler gem

## Setup

1. Install dependencies:
```bash
bundle install
```

2. Run tests:
```bash
bundle exec rspec
```

## TDD Process

This implementation follows the Red-Green-Refactor cycle of TDD:

- **Test**: Empty string should return 0
- **Implementation**: Return 0 if input is empty or nil
- **Status**: ✅ Passing

- **Test**: Single number string should return that number
- **Implementation**: Parse single number and return it
- **Status**: ✅ Passing

- **Test**: "1,5" should return 6
- **Implementation**: Split by comma, convert to integers, sum
- **Status**: ✅ Passing

- **Test**: "1,2,3,4,5" should return 15
- **Implementation**: Same as step 3, handles multiple numbers
- **Status**: ✅ Passing

- **Test**: "1\n2,3" should return 6
- **Implementation**: Replace newlines with delimiter before splitting
- **Status**: ✅ Passing

- **Test**: "//;\n1;2" should return 3
- **Implementation**: Detect custom delimiter format, extract delimiter, use it for splitting
- **Status**: ✅ Passing

- **Test**: Negative numbers should raise exception with message
- **Implementation**: Check for negatives, collect them, raise exception with formatted message
- **Status**: ✅ Passing

## Usage Examples

```ruby
require_relative 'string_calculator'

calculator = StringCalculator.new

# Empty string
calculator.add("")           # => 0

# Single number
calculator.add("1")          # => 1

# Multiple numbers
calculator.add("1,5")        # => 6
calculator.add("1,2,3,4,5")  # => 15

# Newlines
calculator.add("1\n2,3")     # => 6

# Custom delimiter
calculator.add("//;\n1;2")   # => 3

# Negative numbers (raises exception)
calculator.add("1,-2,3")     # => raises "negative numbers not allowed -2"
calculator.add("1,-2,-3,4")  # => raises "negative numbers not allowed -2,-3"
```

## Test Results

All tests are passing:

```

Finished in 0.01127 seconds
8 examples, 0 failures
```

## Notes

- The implementation handles edge cases like empty strings and nil values
- Custom delimiters are detected by the "//[delimiter]\n" pattern
- Negative numbers are collected and shown in the exception message
- The code is clean, readable, and follows Ruby conventions
