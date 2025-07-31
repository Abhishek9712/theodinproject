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
      respond_to do |format|
        format.html
        format.csv do
          headers['Content-Disposition'] = "attachment; filename=\"learners-#{Date.today}.csv\""
          headers['Content-Type'] ||= 'text/csv'
          render plain: User.to_csv
        end
      end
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

      max_lessons_subquery = ProjectSubmission
        .where(is_approved: true)
        .group(:user_id)
        .select('user_id, MAX(lesson_id) as max_lesson_id')

      @monkcoins = User
        .joins("JOIN (#{max_lessons_subquery.to_sql}) ps ON users.id = ps.user_id")
        .joins("JOIN lessons ON lessons.id = ps.max_lesson_id")
        .select('users.username', 'users.monkcoins', 'lessons.github_path')
        .order('ps.max_lesson_id DESC')

    end

   def project_leaderboard
      max_lessons_subquery = ProjectSubmission
        .where(is_approved: true)
        .group(:user_id)
        .select('user_id, MAX(lesson_id) as max_lesson_id')

      @leaderboard = User
        .joins("JOIN (#{max_lessons_subquery.to_sql}) ps ON users.id = ps.user_id")
        .joins("JOIN lessons ON lessons.id = ps.max_lesson_id")
        .select('users.id', 'users.username', 'ps.max_lesson_id', 'lessons.github_path')
        .order('ps.max_lesson_id DESC')
    end


    private

    def authorize_admin
      return if AdminUserPolicy.new(current_admin_user).delete_learner?

      redirect_to admin_learners_path, alert: 'You are not authorized to perform this action'
    end
  end
end
