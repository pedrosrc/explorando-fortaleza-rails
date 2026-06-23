Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  root "places#index"

  resources :places
  get  "login",  to: "sessions#new",     as: :new_session
  post "login",  to: "sessions#create",  as: :session
  delete "logout", to: "sessions#destroy", as: :destroy_session

  namespace :api do
    namespace :v1 do
      resources :places, only: [ :index ]
    end
  end
end
