module DropDead
  class Player
    DEAD_FACES = [2, 5].freeze

    attr_reader :name, :final_score

    def initialize(name, sides, dice_count)
      @name = name
      @dice = Dice.new(sides, dice_count)
      @score_sheet = ScoreSheet.new
      @final_score = nil
    end

    def take_turn
      raise 'player has dropped dead' if dropped_dead?

      rolls = []
      loop do
        faces = @dice.roll
        if faces.none? { |face| DEAD_FACES.include?(face) }
          points = faces.sum
          @score_sheet.write_points(points)
          rolls << { faces: faces, points: points, removed: 0 }
        else
          before = @dice.count
          @dice.remove_dice(*DEAD_FACES)
          rolls << { faces: faces, points: 0, removed: before - @dice.count }
          break
        end
      end
      @final_score = @score_sheet.tally_points if @dice.empty?
      rolls
    end

    def dropped_dead?
      @dice.empty?
    end

    def dice_remaining
      @dice.count
    end
  end
end
