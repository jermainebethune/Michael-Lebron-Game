Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  root "sessions#new"

  get    "login",  to: "sessions#new"
  post   "login",  to: "sessions#create"
  delete "logout", to: "sessions#destroy"

  resource :password, only: [:edit, :update]

  get  "forgot_password", to: "forgot_passwords#new"
  get  "forgot_password/lookup", to: "forgot_passwords#lookup"
  post "forgot_password", to: "forgot_passwords#verify"
  get  "reset_password",  to: "forgot_passwords#edit"
  patch "reset_password", to: "forgot_passwords#update"

  resource :game, only: [:show] do
    post :move, on: :member
    post :reset, on: :member
  end
end
