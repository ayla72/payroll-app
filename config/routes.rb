Rails.application.routes.draw do
  # API routing
  scope module: 'api', defaults: {format: 'json'} do
    namespace :v1 do
      # provide the routes for the API here
      get '/employees', to: 'employees#index', as: :employees
      get '/shifts/:id', to: 'shifts#show', defaults: { format: 'json' }, as: :shift
      get 'stores', to: 'stores#index'
      get 'stores/:id', to: 'stores#show'
      get '/stores/:id/upcoming', to: 'stores#upcoming', as: :upcoming_shifts
    end
  end

  # Routes for regular HTML views go here...









  # You can have the root of your site routed with 'root'


end
