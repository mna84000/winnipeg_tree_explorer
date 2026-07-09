Rails.application.routes.draw do
  get "neighbourhoods/index"
  get "neighbourhoods/show"
  root "trees#index"

  resources :trees, only: [ :index, :show ]
  resources :categories, only: [ :index, :show ]
  resources :neighbourhoods, only: [ :index, :show ]

  get "about", to: "pages#about"
end
