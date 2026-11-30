Rails.application.routes.draw do
  # For details on the DSL available within this file, see https://guides.rubyonrails.org/routing.html
  root 'application#index'

  # The secret travels in the Authorization header, never in the URL.
  resources :key_pairs, constraints: { id: /.+\.json/ }, only: [:show, :create]

  # Legacy: the secret as the :api_id path segment, which puts it in every
  # request log. Kept only until promise_authentication sends the header;
  # remove it then and rotate API_SECRET.
  resources :api, only: [] do
    resources :key_pairs, constraints: { id: /.+\.json/ }, only: [:show, :create]
  end
end
