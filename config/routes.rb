Rails.application.routes.draw do
  # For details on the DSL available within this file, see https://guides.rubyonrails.org/routing.html
  root 'application#index'

  # The secret travels in the Authorization header, never in the URL.
  resources :key_pairs, constraints: { id: /.+\.json/ }, only: [:show, :create]
end
