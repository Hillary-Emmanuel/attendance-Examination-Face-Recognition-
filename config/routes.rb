Rails.application.routes.draw do
  resources :exams

  namespace :api do
    namespace :v1 do
      # Authentication
      devise_for :users,
        defaults: { format: :json },
        path: '',
        path_names: {
          sign_in: 'login',
          sign_out: 'logout',
          registration: 'signup'
        },
        controllers: {
          sessions: 'api/v1/users/sessions',
          registrations: 'api/v1/users/registrations'
        }

      # Main resources
      resources :students, only: %i[index show create update destroy]
      resources :attendances, only: %i[index show create update]
      post 'attendances/mark', to: 'attendances#mark'
      get 'attendances/today', to: 'attendances#today'
    end
  end

  get "up" => "rails/health#show", as: :rails_health_check
end
