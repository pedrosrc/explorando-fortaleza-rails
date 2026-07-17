Rails.application.routes.draw do
  root to: "places#index"
  get "up" => "rails/health#show", as: :rails_health_check


  # Fluxo público — apenas leitura
  resources :places, only: [ :index, :show ] do
    collection do
      get :random
    end
  end
  resources :suggestions, only: [ :create ]

  # Sessão de admin
  get    "login",  to: "sessions#new",     as: :new_session
  post   "login",  to: "sessions#create",  as: :session
  delete "logout", to: "sessions#destroy", as: :destroy_session

  # Painel administrativo — CRUD completo, protegido por autenticação
  namespace :admin do
    root "places#index"
    resources :places
    resources :suggestions, only: [ :index, :show, :destroy ]
  end
end
