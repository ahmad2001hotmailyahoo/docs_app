Rails.application.routes.draw do
  root "documents#index"

  resource :session, only: %i[new create destroy]
  resources :documents, only: %i[index show create update] do
    resources :shares, only: %i[create destroy]
  end

  get "up" => "rails/health#show", as: :rails_health_check
end
