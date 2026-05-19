class AuthController < ApplicationController
  def signup
    if request.post?
      if User.find_by(email: params[:email])
        flash[:alert] = "Email already exists"
        render :signup
        return
      end
      @user = User.new(user_params)
      if @user.save
        session[:user_id] = @user.id
        redirect_to products_index_path
      else
        flash[:alert] = "Try again"
        render :signup
      end
    end
  end

  def login
    if request.post?
      @user = User.find_by(email: params[:email])
      if @user&.authenticate(params[:password])
        session[:user_id] = @user.id
        redirect_to products_index_path, notice: "Login successful!"
      else
        flash[:alert] = "Invalid Email/Password"
        render :login
      end
    end
  end
  def logout
    session[:user_id] = nil
    redirect_to login_path, notice: "Logged out successfully!"
  end

  private

  def user_params
      params.expect(:firstname, :lastname, :email, :password)
  end
end
