# app/controllers/sessions_controller.rb
class SessionsController < ApplicationController
  def new
  end

  def create
    user = User.find_by(email: params[:email])
    p "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa1"
    p user.authenticate(params[:password])
    if user && user.authenticate(params[:password])
      session[:user_id] = user.id
      Rails.logger.debug "SESSION: #{session[:user_id]}"
      Rails.logger.debug "AUTH RESULT: #{user.authenticate(params[:password])}"
      redirect_to root_path
    else
      flash.now[:alert] = "ログイン失敗"
      render :new
    end
  end


  def destroy
    session[:user_id] = nil
    redirect_to login_path, notice: "ログアウトしました"
  end
end
