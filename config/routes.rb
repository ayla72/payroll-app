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
  resources :pay_grades, except: [:destroy]
  resources :jobs, except:[:show]
  get 'home', to: 'home#index', as: :home
  get 'home/about', to: 'home#about', as: :about
  get 'home/contact', to: 'home#contact', as: :contact
  get 'home/privacy', to: 'home#privacy', as: :privacy
  get 'home/search', to: 'home#search', as: :search

  get 'employees/new', to: 'employees#new', as: :signup
  get 'employee/edit', to: 'employees#edit', as: :edit_current_employee
  get 'login', to: 'sessions#new', as: :login
  get 'logout', to: 'sessions#destroy', as: :logout

  # get 'pay_grades/new', to: 'pay_grades#new', as: :new_pay_grade
  # get 'pay_grade_rates/new', to: 'pay_grade_rates#new', as: :new_pay_grade_rate
  # get 'pay_grade_rates/edit', to: 'pay_grade_rates#edit', as: :edit_pay_grade_rates
  # get 'pay_grades', to: 'pay_grades#create', as: :pay_grades
  # get 'pay_grade_rates', to: 'pay_grade_rates#create', as: :pay_grade_rates



  # Routes for regular HTML views go here...









  # You can have the root of your site routed with 'root'
  root "home#index"

end
