Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # API routes
  namespace :api do
    namespace :v1 do
      post 'example', to: 'example#create'
      get 'invalid_json', to: 'example#invalid_json'
    end
  end

  # Error handling route
  match "/400", to: "errors#show", via: :all
  match "/404", to: "errors#show", via: :all
  match "/500", to: "errors#show", via: :all
end
