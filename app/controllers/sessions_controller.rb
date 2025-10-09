class SessionsController < ApplicationController
  def new
    redirect_to root_path, alert: 'Você já está logado.' if current_user
  end

  def create
    @user = User.find_by(email: params[:email])
    if @user&.authenticate(params[:password])
      session[:user_id] = @user.id
      redirect_to session.delete(:return_to_after_authenticating) || root_path
    else
      flash[:alert] = 'Credenciais inválidas.'
      render :new
    end
  end

  def destroy
    session[:user_id] = nil
    redirect_to new_session_path, notice: 'Logout realizado com sucesso!'
  end
end
