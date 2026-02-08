class ApplicationController < ActionController::Base
  allow_browser versions: :modern
  stale_when_importmap_changes

  private

  def current_user
    @current_user ||= User.find_by(id: session[:user_id]) if session[:user_id]
  end
  helper_method :current_user

  def require_login
    unless current_user
      redirect_to login_path, alert: "Please sign in to continue."
    end
  end

  def require_password_change
    if current_user&.must_change_password?
      redirect_to edit_password_path, notice: "Please set a secure password to continue."
    end
  end
end
