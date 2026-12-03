module DropDead
  class ScoreSheet
    def initialize
      @entries = []
    end

    def write_points(points)
      @entries << points
      nil
    end

    def tally_points
      @entries.sum
    end
  end
end
