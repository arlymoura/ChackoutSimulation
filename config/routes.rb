Rails.application.routes.draw do
  require 'sidekiq/web'
  mount Sidekiq::Web => '/sidekiq' if Rails.env.development?

  get "up" => "rails/health#show", as: :rails_health_check

  resources :customers

  root "customers#index"
end
