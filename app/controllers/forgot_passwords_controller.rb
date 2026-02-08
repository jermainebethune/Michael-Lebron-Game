class ForgotPasswordsController < ApplicationController
  def new
  end

  def verify
    user = User.find_by(username: params[:username])

    if user.nil?
      flash.now[:alert] = "Username not found."
      render :new, status: :unprocessable_entity
      return
    end

    if user.security_question.blank?
      flash.now[:alert] = "No security question set for this account. Contact an administrator."
      render :new, status: :unprocessable_entity
      return
    end

    # Step 1: Username submitted without an answer - show the security question
    if params[:security_answer].blank?
      session[:forgot_username] = params[:username]
      redirect_to reset_password_path(step: "question")
      return
    end

    # Step 2: Answer submitted - verify it
    if user.authenticate_security_answer(params[:security_answer].to_s)
      session.delete(:forgot_username)
      session[:reset_user_id] = user.id
      redirect_to reset_password_path
    else
      session[:forgot_username] = params[:username]
      redirect_to reset_password_path(step: "question"), alert: "Incorrect security answer. Please try again."
    end
  end

  def edit
    if params[:step] == "question" && session[:forgot_username]
      user = User.find_by(username: session[:forgot_username])
      @username = session[:forgot_username]
      @security_question = user&.security_question
      render :ask_question
      return
    end

    unless session[:reset_user_id]
      redirect_to forgot_password_path, alert: "Please verify your identity first."
      return
    end
    @user = User.find(session[:reset_user_id])
  end

  def update
    unless session[:reset_user_id]
      redirect_to forgot_password_path, alert: "Please verify your identity first."
      return
    end

    @user = User.find(session[:reset_user_id])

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

    @user.password = params[:password]
    @user.password_confirmation = params[:password_confirmation]
    @user.must_change_password = false

    if @user.save
      session.delete(:reset_user_id)
      redirect_to login_path, notice: "Password reset successfully! Please sign in."
    else
      flash.now[:alert] = @user.errors.full_messages.join(". ")
      render :edit, status: :unprocessable_entity
    end
  end
end
