Rails.application.routes.draw do
  get "users/new"
  get "users/create"
  get "sessions/new"
  resources :orders
  resources :cartprods
  root "shopper#index"

  resources :products
  resources :carts, only: [:show]
  resources :cartprods, only: [:create, :update, :destroy]
  resources :users, only: [:new, :create]
  resources :orders, only: [:index, :show, :new, :create]
  resources :products do
    resources :reviews, only: [:create, :edit, :update, :destroy]
  end 
  get "up" => "rails/health#show", as: :rails_health_check
  get "login", to: "sessions#new"
  post "login", to: "sessions#create"
  delete "logout", to: "sessions#destroy"
end