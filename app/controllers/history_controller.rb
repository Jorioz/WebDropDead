class HistoryController < ApplicationController
  before_action :require_login

  def index
    @games = saved_games
  end

  def show
    @number = params[:number].to_i
    @game = saved_games.offset(@number - 1).first if @number.positive?
    return if @game

    @games = saved_games
    flash.now[:alert] = "No saved game with ID #{params[:number]}."
    render :index, status: :unprocessable_content
  end

  private

  def saved_games
    Game.joins(:user)
        .where(users: { id: session[:user_id] })
        .select("games.*, users.username")
        .order(:created_at, :id)
  end
end
