Rails.application.routes.draw do
  resource :session
  resources :passwords, param: :token
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  resources :receipts, only: [ :index ]
  resources :temple_poojas, only: [ :index, :new, :create, :edit, :update ] do
    member do
      patch :deactivate
      patch :activate
    end
  end

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  get "temple_suspended", to: "errors#temple_suspended", as: :temple_suspended
  get "not_found", to: "errors#not_found", as: :not_found
  get "unauthorized", to: "errors#unauthorized", as: :unauthorized

  # Defines the root path route ("/")
  root to: redirect("/temple_poojas")
end
