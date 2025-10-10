Rails.application.routes.draw do
  root 'links#index'

  get '/:short_url', to: 'links#redirect', as: 'redirect_link'

  resources :links, only: [:index, :create, :destroy]
  resources :sessions, only: [:new, :create]

  # Logout simples
  delete '/logout', to: 'sessions#destroy', as: 'logout'
end
