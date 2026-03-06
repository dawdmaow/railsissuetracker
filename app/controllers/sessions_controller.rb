class SessionsController < ApplicationController
  def new
  end

  def create
    user = User.find_by(username: params[:username].to_s.downcase.strip)

    if user&.authenticate(params[:password].to_s)
      session[:user_id] = user.id
      redirect_to projects_path, notice: "Logged in."
    else
      flash.now[:alert] = "Invalid username or password."
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    session.delete(:user_id)
    redirect_to login_path, notice: "Logged out."
  end
end
