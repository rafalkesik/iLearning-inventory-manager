Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check
  get "questionnaire" => "pages#questionnaire"
  
  devise_for :users
  resources :users, only: %i[index show] do
    post :salesforce_account, on: :member
    collection do
      delete :bulk_destroy
      patch  :bulk_promote
      patch  :bulk_downgrade
    end
  end
  resources :inventories, only: %i[index show new create destroy] do
    resources :fields, only: %i[new create] do
      patch :move, on: :member
      delete :bulk_destroy, on: :collection
    end
    resources :items, only: %i[show new create update] do
      delete :bulk_destroy, on: :collection
      resources :field_values, only: [] do
        patch  :bulk_update, on: :collection
      end
    end
  end
  resources :categories,  only: %i[new create]
  resources :tags,        only: %i[new create]

  root "inventories#index"
end
