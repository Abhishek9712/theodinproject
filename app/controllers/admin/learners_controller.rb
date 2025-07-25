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
        latest_subquery = ProjectSubmission
        .select('DISTINCT ON (user_id) project_submissions.id, project_submissions.user_id, project_submissions.lesson_id')
        .where(is_approved: true)
        .order('user_id, created_at DESC')

      @learners = User
        .joins(:project_submissions)
        .joins("INNER JOIN (#{latest_subquery.to_sql}) latest_sub ON latest_sub.user_id = users.id")
        .joins('INNER JOIN lessons ON lessons.id = latest_sub.lesson_id')
        .joins('INNER JOIN sections ON sections.id = lessons.section_id')
        .joins('INNER JOIN courses ON courses.id = sections.course_id')
        .where(project_submissions: { is_approved: true })
        .group('users.id, users.username, lessons.title, sections.title, courses.title')
        .select('users.id, users.username, COUNT(project_submissions.id) AS approved_count, lessons.title AS lesson_title, sections.title AS section_title, courses.title AS course_title')
        .order('approved_count DESC')
      
    end





  

    private

    def authorize_admin
      return if AdminUserPolicy.new(current_admin_user).delete_learner?

      redirect_to admin_learners_path, alert: 'You are not authorized to perform this action'
    end
  end
end
