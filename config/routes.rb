Rails.application.routes.draw do
  root to: "places#index"
  get "up" => "rails/health#show", as: :rails_health_check


  resources :places, only: [ :index, :show ] do
    collection do
      get :random
    end
  end
  resources :suggestions, only: [ :create ]

  get    "login",  to: "sessions#new",     as: :new_session
  post   "login",  to: "sessions#create",  as: :session
  delete "logout", to: "sessions#destroy", as: :destroy_session

  namespace :admin do
    root "places#index"
    resources :places do
      collection do
        post :generate_description
      end
    end
    resources :suggestions, only: [ :index, :show, :destroy ]
    resource :ai_settings, only: [ :edit, :update ]
  end
end
