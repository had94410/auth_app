# config/routes.rb
Rails.application.routes.draw do
  devise_for :users
  get "home/index"
  #root "sessions#new"
  root "home#index"
  get  "/signup", to: "users#new"
  post "/users",  to: "users#create"

  get    "/login",  to: "sessions#new"
  post   "/login",  to: "sessions#create"
  delete "/logout", to: "sessions#destroy"
end
