class ApplicationController < ActionController::Base
  before_action :require_login
  helper_method :current_user

  rescue_from ActiveRecord::RecordNotFound, with: :render_no_access

  private

  def current_user
    @current_user ||= User.find_by(id: session[:user_id])
  end

  def require_login
    redirect_to new_session_path unless current_user
  end

  def render_no_access
    render "shared/no_access", status: :not_found
  end
end
