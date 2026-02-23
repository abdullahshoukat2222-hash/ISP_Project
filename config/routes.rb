Rails.application.routes.draw do
  devise_for :users
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
   root "home#index"
  get "contact", to: "home#contact"
   get "about", to: "home#about" 
   get "plans", to: "home#plans"
   
  get  "customers",      to: "customers#index",  as: :customers
  get  "customers/new",  to: "customers#new",    as: :new_customer
  post "customers",      to: "customers#create"

 post '/add_customer', to: 'customers#create', as: 'add_customer'
 get '/customers/:id/edit_info', to: 'customers#edit', as: 'edit_customer'
 put '/customers/:id', to: 'customers#update', as: 'update_customer'
 get '/customers/:id', to: 'customers#delete', as: 'delete_customer'

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
