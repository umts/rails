# frozen_string_literal: true

Rails.application.routes.draw do
  root 'demos#index'

  resources :demos, only: :show

  post :settings, to: 'settings#update'

  resources :users, only: :show
end
