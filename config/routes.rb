Rails.application.routes.draw do
  root "animes#index"

  resources :animes do
    resources :characters
  end

  get "insights", to: "insights#index"
end