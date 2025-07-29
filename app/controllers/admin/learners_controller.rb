module Admin
  class LearnersController < Admin::BaseController
    before_action :authorize_admin, only: %i[destroy]

    def index
      users = if params[:search_term].present?
                User.search_by(params[:search_term]).order(created_at: :desc)
              else
                User.order(created_at: :desc)
              end

      @pagy, @learners = pagy(users, items: 20)
    end

    def show
      @learner = User.find(params[:id])
    end

    def destroy
      @learner = User.find(params[:id])

      current_admin_user.create_activity(
        key: 'admin_user.deleted_learner',
        owner: current_admin_user,
        params: { email: @learner.email }
      )

      @learner.destroy
      redirect_to admin_learners_path, notice: 'Learner deleted'
    end

    def leaderboard
      @leaderboard = User
        .where('monkcoins > 0')
        .order(monkcoins: :desc)
        .select(:id, :username, :monkcoins)
        .to_a
    end

    private

    def authorize_admin
      return if AdminUserPolicy.new(current_admin_user).delete_learner?

      redirect_to admin_learners_path, alert: 'You are not authorized to perform this action'
    end
  end
end
