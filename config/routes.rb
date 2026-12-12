Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  root "pages#home"
  get "about", to: "pages#about"
  get "publications", to: "pages#publications"
  get "writing", to: "posts#index"
  get "feed", to: "posts#feed", defaults: { format: :atom }
  get "sitemap.xml", to: "posts#sitemap", defaults: { format: :xml }
  get "robots.txt", to: "posts#robots", defaults: { format: :text }
  get ":slug", to: "posts#show", as: :post, constraints: { slug: /[a-z0-9]+(-[a-z0-9]+)*/ }
end
