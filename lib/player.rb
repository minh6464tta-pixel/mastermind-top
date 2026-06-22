# Player class dealing with handling player inputs
class Player
  attr_accessor :answer

  def initialize
    @answer = []
  end

  def handle_input
    puts 'Enter your guess (4 digit, 1 to 6 for each digit): '
    guess = validate_input
            .to_s
            .chars
            .map(&:to_i)
    p guess
    guess
  end

  def validate_input
    digit = gets.chomp.to_i
    until conditions?(digit)
      puts 'Invalid input, please try again: '
      digit = gets.chomp.to_i
    end
    digit
  end

  def conditions?(digit)
    guess = []

    return false if digit.zero?

    return false unless (1..9).cover?(digit / 1000)

    4.times do
      guess.push(digit / 1000)
      digit = (digit - (digit / 1000 * 1000)) * 10
    end

    guess.all? { |ele| (1..6).cover?(ele) }
  end
end
