Rails.application.routes.draw do
  resources :users, only: [ :show ] do
    get :redemptions, on: :member
  end

  resources :rewards, only: [ :index ]

  resources :redemptions, only: [ :create ]
end
