Rails.application.routes.draw do
  post "auth/signup", to: "auth#signup"
  post "auth/login", to: "auth#login"
  delete "auth/logout", to: "auth#logout"
  get "auth/login", to: "auth#login", as: :login
  get "auth/signup", to: "auth#signup", as: :signup
  
  get "products/index", to: "products#index"
  get "products/show/:id", to: "products#show", as: :products_show
  get "products/search", to: "products#search"
  root "auth#login"

  Rails.application.routes.draw do
    resource :cart, only: [:show, :destroy]
    resources :cart_items, only: [:create, :update, :destroy]
  end
  get "orders", to: "orders#index",  as: :orders
  get "orders/:id", to: "orders#show",   as: :order
  post "orders", to: "orders#create", as: :orders_create
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
