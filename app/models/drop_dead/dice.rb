module DropDead
  class Dice
    attr_reader :count

    def initialize(sides, count)
      @sides = sides
      @count = count
      @last_roll = []
    end

    def roll
      random = Random.new
      @last_roll = Array.new(@count) { random.rand(1..@sides) }
    end

    def remove_dice(*faces)
      @count -= @last_roll.count { |face| faces.include?(face) }
    end

    def empty?
      @count.zero?
    end
  end
end
