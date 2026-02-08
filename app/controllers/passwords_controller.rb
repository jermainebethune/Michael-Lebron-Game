class PasswordsController < ApplicationController
  before_action :require_login

  def edit
  end

  def update
    if params[:password].blank?
      flash.now[:alert] = "Password cannot be blank."
      render :edit, status: :unprocessable_entity
      return
    end

    if params[:password] != params[:password_confirmation]
      flash.now[:alert] = "Password confirmation doesn't match."
      render :edit, status: :unprocessable_entity
      return
    end

    current_user.password = params[:password]
    current_user.password_confirmation = params[:password_confirmation]
    current_user.must_change_password = false

    if params[:security_question].present? && params[:security_answer].present?
      current_user.security_question = params[:security_question]
      current_user.security_answer = params[:security_answer]
    end

    if current_user.save
      redirect_to game_path, notice: "Password updated successfully! Enjoy the game."
    else
      flash.now[:alert] = current_user.errors.full_messages.join(". ")
      render :edit, status: :unprocessable_entity
    end
  end
end
