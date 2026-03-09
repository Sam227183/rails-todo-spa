Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html
  resource :tasks, only: [:create, :update, :destroy]
  root 'tasks#index'
end
