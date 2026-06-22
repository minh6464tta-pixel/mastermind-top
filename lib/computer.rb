# Computer class handling code generation and evaluation
class Computer
  attr_reader :evaluation, :code

  def initialize
    @code = []
  end

  def set_code(code)
    @code = code
  end

  def generate_code
    4.times do
      prsg = Random.new
      @code.push(prsg.rand(6).floor + 1)
    end

    @code = @code.join
  end

  def wipe
    @code = []
  end
end
