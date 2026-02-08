class GamesController < ApplicationController
  before_action :require_login
  before_action :require_password_change

  def show
    initialize_game
  end

  def move
    initialize_game
    position = params[:position].to_i

    if @board[position].nil? && @winner.nil?
      @board[position] = @current_player

      @winner = check_winner
      if @winner
        @game_over = true
      elsif @board.compact.length == 9
        @draw = true
        @game_over = true
      else
        @current_player = @current_player == "X" ? "O" : "X"
        # AI move for single player
        ai_move if @current_player == "O" && !@game_over
      end

      save_game
    end

    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to game_path }
    end
  end

  def reset
    session.delete(:game_board)
    session.delete(:current_player)
    session.delete(:winner)
    session.delete(:draw)

    respond_to do |format|
      format.turbo_stream {
        initialize_game
        render turbo_stream: turbo_stream.replace("game_container", partial: "games/board")
      }
      format.html { redirect_to game_path }
    end
  end

  private

  def initialize_game
    @board = session[:game_board] || Array.new(9)
    @current_player = session[:current_player] || "X"
    @winner = session[:winner]
    @draw = session[:draw] || false
    @game_over = @winner.present? || @draw
  end

  def save_game
    session[:game_board] = @board
    session[:current_player] = @current_player
    session[:winner] = @winner
    session[:draw] = @draw
  end

  def ai_move
    # Try to win
    move = find_best_move("O")
    # Try to block
    move ||= find_best_move("X")
    # Take center
    move ||= 4 if @board[4].nil?
    # Take a corner
    move ||= [0, 2, 6, 8].find { |i| @board[i].nil? }
    # Take any available
    move ||= @board.index(nil)

    if move
      @board[move] = "O"
      @winner = check_winner
      if @winner
        @game_over = true
      elsif @board.compact.length == 9
        @draw = true
        @game_over = true
      else
        @current_player = "X"
      end
    end
  end

  def find_best_move(mark)
    winning_lines.each do |line|
      marks = line.map { |i| @board[i] }
      if marks.count(mark) == 2 && marks.count(nil) == 1
        return line[marks.index(nil)]
      end
    end
    nil
  end

  def check_winner
    winning_lines.each do |line|
      marks = line.map { |i| @board[i] }
      return marks[0] if marks.uniq.length == 1 && marks[0].present?
    end
    nil
  end

  def winning_lines
    [
      [0, 1, 2], [3, 4, 5], [6, 7, 8], # rows
      [0, 3, 6], [1, 4, 7], [2, 5, 8], # cols
      [0, 4, 8], [2, 4, 6]             # diags
    ]
  end
end
