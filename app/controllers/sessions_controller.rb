class SessionsController < ApplicationController
  def new
    redirect_to game_path if current_user && !current_user.must_change_password?
  end

  def create
    user = User.find_by(username: params[:username])

    if user&.authenticate(params[:password])
      session[:user_id] = user.id

      if user.must_change_password?
        redirect_to edit_password_path, notice: "Welcome! For your security, please set a new password that meets NIST guidelines."
      else
        redirect_to game_path, notice: "Welcome back, #{user.username}!"
      end
    else
      flash.now[:alert] = "Invalid username or password."
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    session[:user_id] = nil
    redirect_to login_path, notice: "You have been signed out."
  end
end
