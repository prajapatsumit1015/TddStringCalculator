class StringCalculator  
  def add(numbers)
    return 0 if numbers.nil? || numbers.empty?

    delimiter = ','
    if numbers.start_with?('//')
      delimiter_end = numbers.index("\n")
      delimiter = numbers[2...delimiter_end]
      numbers = numbers[(delimiter_end + 1)..-1]
    end
    
    numbers = numbers.gsub("\n", delimiter)    
    number_array = numbers.split(delimiter).map(&:to_i)

    negatives = number_array.select { |n| n < 0 }
    unless negatives.empty?
      negative_list = negatives.join(',')
      raise "negative numbers not allowed #{negative_list}"
    end

    number_array.sum
  end
end
