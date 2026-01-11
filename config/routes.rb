Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  resources :products, only: %i[index show] do
    scope module: :products do
      resources :reviews, only: %i[new create]
    end
  end

  root "home#show"
end
