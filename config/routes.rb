Rails.application.routes.draw do
  # Public routes
  root "pages#home"

  resources :projects, only: [ :index, :show ]
  resources :contacts, only: [ :new, :create ]

  # Admin routes
  namespace :admin do
    get "login", to: "sessions#new"
    post "login", to: "sessions#create"
    delete "logout", to: "sessions#destroy"

    root "dashboard#index"
    resource :profile, only: [ :edit, :update ]
    resources :projects
    resources :skills
    resources :experiences
    resources :educations
    resources :contacts, only: [ :index, :show, :destroy ]
  end

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check
end
