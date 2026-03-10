Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html
  resources :tasks, only: [:index, :create, :destroy, :edit, :update]
  root 'tasks#index'
  patch 'tasks/:id/toggle_complete', to: 'tasks#toggle_complete', as: 'toggle_complete_task'
end
