module DropDead
  class AutoDropDead
    attr_reader :winners, :last_dead

    def play_game(sides, dice_count, player_count)
      validate(sides, dice_count, player_count)
      start_game(sides, dice_count, player_count)

      play_round until @active_players.empty?
      announce_winner
      @log.join("\n")
    end

    private

    def validate(sides, dice_count, player_count)
      unless [sides, dice_count, player_count].all? { |arg| arg.is_a?(Integer) }
        raise ArgumentError, 'sides, dice_count and player_count must be Integers'
      end
      raise ArgumentError, 'sides must be >= 6' if sides < 6
      raise ArgumentError, 'dice_count must be >= 2' if dice_count < 2
      raise ArgumentError, 'player_count must be >= 1' if player_count < 1
    end

    def start_game(sides, dice_count, player_count)
      @log = []
      @players = (1..player_count).map { |n| Player.new("Player #{n}", sides, dice_count) }
      @active_players = @players.dup
      @round = 0
      @last_dead = nil
      @winners = []
      @log << "Drop Dead: #{player_count} player(s), #{dice_count} dice, #{sides} sides"
    end

    def play_round
      @round += 1
      @log << "\n=== Round #{@round} ==="
      @active_players.dup.each do |player|
        log_turn(player, player.take_turn)
        remove_from_active_players(player) if player.dropped_dead?
      end
    end

    def remove_from_active_players(player)
      @active_players.delete(player)
      @last_dead = player
      @log << "  #{player.name} drops dead with #{player.final_score} points"
    end

    def log_turn(player, rolls)
      @log << "#{player.name}:"
      rolls.each do |roll|
        result = if roll[:removed].zero?
                   "scores #{roll[:points]}"
                 else
                   "2/5 rolled, #{roll[:removed]} dice removed"
                 end
        @log << "  rolled #{roll[:faces].join(', ')} -> #{result}"
      end
      @log << "  dice left: #{player.dice_remaining}"
    end

    def announce_winner
      top = @players.map(&:final_score).max
      @winners = @players.select { |p| p.final_score == top }
      @log << "\n=== Final Standings ==="
      @players.sort_by.with_index { |p, i| [-p.final_score, i] }.each do |p|
        mark = @winners.include?(p) ? '  <- winner' : ''
        @log << "#{p.name}: #{p.final_score}#{mark}"
      end
      @log << "Last to drop dead: #{@last_dead.name}"
      label = @winners.size > 1 ? 'Joint winners' : 'Winner'
      @log << "#{label}: #{@winners.map(&:name).join(', ')} with #{top} points"
    end
  end
end
