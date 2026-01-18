Rails.application.routes.draw do
  devise_for :users, controllers: {
    sessions: 'users/sessions',
    registrations: 'users/registrations'
  }
  
  get "up" => "rails/health#show", as: :rails_health_check

  get '/member_details' => 'members#index'

  namespace :api do
    namespace :v1 do
      resources :companies
    end
  end

end
