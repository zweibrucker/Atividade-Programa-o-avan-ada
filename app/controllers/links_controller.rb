class LinksController < ApplicationController
  before_action :require_authentication

  def index
    @link = Link.new
    @links = current_user.links
  end

  def create
    @link = current_user.links.new(link_params)
    if @link.save
      redirect_to root_path, notice: 'Link encurtado com sucesso!'
    else
      render :index
    end
  end

  def redirect
    link = Link.find_by(short_url: params[:short_url])
    if link
      redirect_to link.original_url, allow_other_host: true
    else
      redirect_to root_path, alert: 'Link não encontrado'
    end
  end

  def destroy
    link = current_user.links.find(params[:id])
    link.destroy
    redirect_to root_path, notice: 'Link excluído com sucesso.'
  end

  private

  def link_params
    params.require(:link).permit(:original_url)
  end

  def require_authentication
    unless current_user
      session[:return_to_after_authenticating] = request.url
      redirect_to new_session_path, alert: 'Você precisa estar logado para acessar esta página.'
    end
  end
end
