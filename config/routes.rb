Rails.application.routes.draw do
  root "home#index"

  devise_for :users

  resources :categories, only: %i[index show], param: :slug
  resources :products, only: %i[index show] do
    resources :reviews, only: %i[create destroy]
  end

  resource :cart, only: [:show] do
    post   "add/:product_id",   to: "carts#add",    as: :add_to
    patch  "update/:item_id",   to: "carts#update", as: :update_item
    delete "remove/:item_id",   to: "carts#remove", as: :remove_item
  end

  resources :orders, only: %i[new create index show] do
    collection do
      post :nova_poshta_cities
      post :nova_poshta_warehouses
      post :liqpay_callback
    end
  end

  resource :account, only: [:show]
  resources :contact_messages, only: %i[new create]

  namespace :admin do
    resources :categories
    resources :products
    resources :orders, only: %i[index show update]
    root "dashboard#index"
  end

  get "up" => "rails/health#show", as: :rails_health_check
end
