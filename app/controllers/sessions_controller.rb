class SessionsController < ApplicationController
  skip_before_action :require_login, only: %i[new create]

  def new
    @users = User.order(:name)
  end

  def create
    user = User.find_by(id: params[:user_id])
    if user
      reset_session
      session[:user_id] = user.id
      redirect_to root_path
    else
      redirect_to new_session_path, alert: "Please choose a user."
    end
  end

  def destroy
    reset_session
    redirect_to new_session_path
  end
end
