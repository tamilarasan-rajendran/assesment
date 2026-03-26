# frozen_string_literal: true


class StringCalculator
  # @param numbers [String]  e.g. "", "1,2", "//;\n1;2"
  # @return [Integer]        sum of all numbers in the string
  # @raise [ArgumentError]   if any negative numbers are present
  def add(numbers)
    return 0 if numbers.empty?

    delimiter, body = delimiter_and_numbers(numbers)
    parsed           = parse_numbers(body, delimiter)

    validate_no_negatives!(parsed)

    parsed.sum
  end

  private

  # Returns [delimiter_regex, numbers_body]
  # Supports the //[delimiter]\n header; defaults to comma + newline.
  def delimiter_and_numbers(numbers)
    if numbers.start_with?("//")
      header, body = numbers.split("\n", 2)
      custom        = Regexp.escape(header[2..]) # everything after "//"
      [/#{custom}/, body]
    else
      [/,|\n/, numbers]
    end
  end

  # Splits the body string by the delimiter and converts to integers.
  def parse_numbers(body, delimiter)
    body.split(delimiter).map(&:to_i)
  end

  # Raises an ArgumentError if any negatives are found, listing all of them.
  def validate_no_negatives!(numbers)
    negatives = numbers.select(&:negative?)
    return if negatives.empty?

    raise ArgumentError, "negative numbers not allowed #{negatives.join(",")}"
  end
end
