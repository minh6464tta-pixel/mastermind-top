# Scoring module
module Evaluate
  def evaluate_code(guess, code)
    evaluation = []

    guess = guess.chars
    code = code.chars

    remaining_code = code.dup
    remaining_guess = guess.dup

    guess.each_with_index do |digit, index|
      next unless digit == remaining_code[index]

      evaluation.push('1')
      remaining_code[index] = nil
      remaining_guess[index] = nil
    end

    remaining_guess.compact.each do |digit|
      if remaining_code.include?(digit)
        evaluation.push('0')
        remaining_code.delete_at(remaining_code.index(digit))
      end
    end

    evaluation.join
  end
end
