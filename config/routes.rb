Rails.application.routes.draw do

  root 'gossips#index'

  get '/team', to: 'static_pages#team'

  get '/contact', to: 'static_pages#contact'

  get '/welcome/:first_name',
      to: 'static_pages#welcome',
      as: 'welcome'

  resources :gossips do
    resources :comments, only: [:create, :edit, :update, :destroy]
    resources :likes,    only: [:create, :destroy]
  end

  resources :users, only: [:show, :new, :create]

  resource :session, only: [:new, :create, :destroy]

end