require_relative 'evaluate'

# Solver class to handle automated code solver
class Solver
  include Evaluate

  def initialize(computer)
    puts 'Initializing'
    colors = '123456'.chars
    @all_answers = colors.product(*[colors] * 3).map(&:join)
    @all_scores = Hash.new { |h, k| h[k] = {} }
    @all_answers.product(@all_answers).each do |guess, answer|
      @all_scores[guess][answer] = evaluate_code(guess, answer)
    end
    @all_answers = @all_answers.to_set
    @computer = computer
  end

  def solve
    puts 'Start solving'
    puts "The code to be solved is #{@computer.code}"
    @possible_answers = @all_answers.dup
    @possible_scores = @all_scores.dup
    @guesses = 0
    while true
      guess = if @guesses > 0
                guess_with_minimax_technique
              else
                '1122'
              end
      @guesses += 1

      @score = evaluate_code(guess, @computer.code)

      if @score == '1111'
        puts "Number of guesses: #{@guesses}"
        puts "The secret code was #{guess}"
        puts '
          ---------------------------
        '
        break
      end

      @possible_answers.keep_if { |answer| @all_scores[guess][answer] == @score }
    end
  end

  def guess_with_minimax_technique
    guesses = @possible_scores.map do |guess, scores_by_answers|
      scores_by_answers = scores_by_answers.slice(*@possible_answers)
      @possible_scores[guess] = scores_by_answers

      score_groups = scores_by_answers.values.group_by(&:itself)
      possibility_counts = score_groups.values.map(&:length)
      worst_case_possibility = possibility_counts.max
      impossible_guess = @possible_answers.include?(guess) ? 0 : 1
      [worst_case_possibility, impossible_guess, guess]
    end
    guess = guesses.min
    guess[2]
  end
end
