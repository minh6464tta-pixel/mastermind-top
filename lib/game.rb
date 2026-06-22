require_relative 'computer'
require_relative 'player'
require_relative 'solver'

# Game class to handle gameplay loop
class Game
  def initialize
    @computer = Computer.new
    @player = Player.new
    @solver = Solver.new(@computer)
    @is_over = false
    @tries = 0
  end

  def announce_over
    puts 'Game over'
    puts "Solution reached in #{@tries} tri(es)"
  end

  def play
    while true
      @computer.generate_code
      @solver.solve
      @computer.wipe
    end
  end
end
