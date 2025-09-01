require 'sidekiq/web'
require 'sidekiq/cron/web'

devise_for :admin_users, path: :admin, module: :admin

namespace :admin do # rubocop:disable Metrics/BlockLength
  root to: 'dashboard#show'
  resource :dashboard, only: :show, controller: :dashboard
    resources :approvals, only: %i[index show] do
      member do
        patch :approve
        patch :reject
      end
    end
  authenticate :admin_user do
    mount Sidekiq::Web => '/sidekiq'
    mount Flipper::UI.app(Flipper) => '/feature_flags', as: :feature_flags
  end
  get  'emails/new', to: 'emails#new', as: :new_email
  post 'emails/send_custom', to: 'emails#send_custom', as: :send_custom_email

  resources :flags, only: %i[index show update]
  resources :learners, only: %i[index show destroy] do
    collection do
      get :leaderboard
      get :project_leaderboard
      get :referrals
    end
  end
  resources :announcements

  resources :team_members do
    resources :password_resets, only: %i[create], controller: 'team_members/password_resets'
    resource :resend_invitation, only: %i[create], controller: 'team_members/resend_invitation'
    resource :deactivation, only: %i[update], controller: 'team_members/deactivation'
    resource :reactivation, only: %i[update], controller: 'team_members/reactivation'
    resource :role, only: %i[edit update], controller: 'team_members/role'
    resource :two_factor_reset, only: %i[update], controller: 'team_members/two_factor_reset'

    collection do
      resources :activities, only: :index, controller: 'team_members/activities', as: :team_activities
    end
  end
  get 'team' => 'team_members#index', as: :team

  resource :profile, only: %i[edit update], controller: :profile do
    resource :password, only: %i[update], controller: 'profile/password'
  end

  namespace :reports do
    resource :lesson_completions, only: :show
    resources :paths, only: :show
    resources :users, only: :index
  end
  resources :blogs

  resources :career_service_requests, only: [:index] do
    member do
      patch :approve
      patch :reject
    end
  end
end
