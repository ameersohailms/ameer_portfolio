Rails.application.routes.draw do
  mount RailsAdmin::Engine => '/admin', as: 'rails_admin'
  devise_for :admin_users, sign_out_via: [:delete, :get]

  get "/profile_image", to: "pages#profile_image", as: :profile_image

  root "pages#home"

  get "/about", to: "pages#about", as: :about
  get "/experience", to: "pages#experience", as: :experience
  get "/skills", to: "pages#skills", as: :skills
  get "/projects", to: "pages#projects", as: :projects
  get "/achievements", to: "pages#achievements", as: :achievements
  get "/contact", to: "pages#contact", as: :contact
  post "/contact", to: "contact_messages#create"
  get "/resume", to: "pages#resume", as: :resume_download

  resources :blog_posts, only: [:index], path: "/blog"
  get "/blog/:slug", to: "blog_posts#show", as: :blog_post

  get "up" => "rails/health#show", as: :rails_health_check
end
