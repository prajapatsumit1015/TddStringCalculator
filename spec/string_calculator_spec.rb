require_relative '../string_calculator'

RSpec.describe StringCalculator do
  let(:calculator) { StringCalculator.new }
  
  describe '#add' do
    it 'returns 0 for empty string' do
      expect(calculator.add('')).to eq(0)
    end
    
    it 'returns the number itself for single number' do
      expect(calculator.add('1')).to eq(1)
    end
    
    it 'returns sum for two comma-separated numbers' do
      expect(calculator.add('1,5')).to eq(6)
    end
    
    it 'returns sum for multiple comma-separated numbers' do
      expect(calculator.add('1,2,3,4,5')).to eq(15)
    end
    
    it 'handles newlines between numbers' do
      expect(calculator.add("1\n2,3")).to eq(6)
    end
    
    it 'supports custom delimiter specified at the start' do
      expect(calculator.add("//;\n1;2")).to eq(3)
    end
    
    it 'throws exception for negative numbers' do
      expect { calculator.add('1,-2,3') }.to raise_error('negative numbers not allowed -2')
    end
    
    it 'shows all negative numbers in exception message' do
      expect { calculator.add('1,-2,-3,4') }.to raise_error('negative numbers not allowed -2,-3')
    end
  end
end
