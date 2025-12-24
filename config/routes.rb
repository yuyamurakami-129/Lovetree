Rails.application.routes.draw do
  get 'errors/not_found'
  get 'errors/internal_error'
  namespace :admin do
    get 'dashboard/index'
  end
  # Devise（ログイン / ログアウト / 新規登録）
  devise_for :users, controllers: {
    sessions: 'users/sessions'
  }

  # ゲストログイン
  devise_scope :user do
    post 'guest_login', to: 'users/sessions#guest_login'
    delete "/logout", to: "users/sessions#destroy", as: :custom_logout
    post 'admin_guest_login', to: 'users/sessions#admin_guest_login'
  end

  namespace :admin do
    get "dashboard", to: "dashboard#index"
  end


  # パートナー設定
  resource :user, only: [] do
    get :partner
    patch :update_partner
  end

  # アプリメイン画面
  root "pages#home"
  get "login", to: "pages#login"     # ← 必要なら残す
  get "tree", to: "trees#show", as: :tree

  # 行動（AffectionAction）
  resources :affection_actions do
    member do
      patch :evaluate
    end
  end

  # ヘルスチェック
  get "up", to: "rails/health#show", as: :rails_health_check

  # 404 / 500 のカスタムエラーページ
  match '/404', to: 'errors#not_found', via: :all
  match '/500', to: 'errors#internal_error', via: :all

end
