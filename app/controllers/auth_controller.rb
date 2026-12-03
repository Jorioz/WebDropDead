class AuthController < ApplicationController
  def login
    @user = User.new
  end

  def sign_in
    user = User.find_by(email: params[:email].to_s.strip.downcase)

    if user.nil?
      flash.now[:alert] = "No account exists for that email. Please sign up as a new user."
    elsif user.password != params[:password]
      flash.now[:alert] = "Wrong password."
    else
      session[:user_id] = user.id
      return redirect_to user_path(user)
    end

    @user = User.new
    render :login, status: :unprocessable_content
  end

  def sign_up
    @user = User.new(params.require(:user).permit(:username, :email, :password))

    if @user.save
      session[:user_id] = @user.id
      redirect_to @user, notice: "Welcome, #{@user.username}!"
    else
      render :login, status: :unprocessable_content
    end
  end

  def logout
    reset_session
    redirect_to root_path, status: :see_other
  end
end
