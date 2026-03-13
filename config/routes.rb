Rails.application.routes.draw do
  resource :session
  resources :passwords, param: :token
  resource :registration, only: %i[ new create ]

  resources :rooms, only: %i[ index new create show ] do
    member do
      post :invite
    end
    resources :messages, only: %i[ create ]
  end

  root to: "rooms#index"
end
