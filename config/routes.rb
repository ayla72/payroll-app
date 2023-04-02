Rails.application.routes.draw do
  # API routing
  scope module: 'api', defaults: {format: 'json'} do
    namespace :v1 do
      # provide the routes for the API here
      get '/employees', to: 'employees#index', as: :employees
      get '/shifts/:id', to: 'shifts#show', defaults: { format: 'json' }, as: :shift
      get '/stores/:id/upcoming', to: 'stores#upcoming', as: :upcoming_shifts
    end
  end
  resources :assignments
  resources :employees
  resources :sessions
  resources :stores, except: [:destroy]
  get 'home', to: 'home#index', as: :home
  get 'home/about', to: 'home#about', as: :about
  get 'home/contact', to: 'home#contact', as: :contact
  get 'home/privacy', to: 'home#privacy', as: :privacy
  get 'home/search', to: 'home#search', as: :search

  get 'employees/new', to: 'employees#new', as: :signup
  get 'employee/edit', to: 'employees#edit', as: :edit_current_employee
  get 'login', to: 'sessions#new', as: :login
  get 'logout', to: 'sessions#destroy', as: :logout



  # Routes for regular HTML views go here...









  # You can have the root of your site routed with 'root'
  root "home#index"

end
