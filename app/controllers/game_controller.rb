class GameController < ApplicationController
  before_action :require_login

  def settings
    @settings = session[:settings] || { "players" => 2, "sides" => 6, "dice" => 5 }
  end

  def play
    @settings = params[:settings] ? params.require(:settings).permit(:players, :sides, :dice).to_h : session[:settings]
    return redirect_to play_path unless @settings

    @transcript = DropDead::AutoDropDead.new.play_game(
      @settings["sides"].to_i, @settings["dice"].to_i, @settings["players"].to_i
    )
    session[:settings] = @settings
    Game.create!(user_id: session[:user_id], players: @settings["players"], sides: @settings["sides"],
                 dice: @settings["dice"], transcript: @transcript)
  rescue ArgumentError => e
    flash.now[:alert] = e.message
    render :settings, status: :unprocessable_content
  end
end
