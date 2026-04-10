Rails.application.routes.draw do
  root 'home#index'

  get  '/checkout', to: 'checkout#new',    as: :checkout_new
  post '/checkout', to: 'checkout#create', as: :checkout_create

  get "up" => "rails/health#show", as: :rails_health_check
  get '/recibo', to: 'checkout#recibo', as: :recibo


  
  