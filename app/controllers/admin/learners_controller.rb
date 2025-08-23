module Admin
  class LearnersController < Admin::BaseController
    before_action :authorize_for_learners
    before_action :authorize_admin, only: %i[destroy]

    def index
      users = if params[:search_term].present?
                User.search_by(params[:search_term]).order(created_at: :desc)
              else
                User.order(created_at: :desc)
              end

      @pagy, @learners = pagy(users)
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

      sql = <<-SQL
      SELECT u.username, u.monkcoins, l.github_path,
      COALESCE(r.total_referrals, 0) AS total_referrals
      FROM users u
      LEFT JOIN (
      SELECT DISTINCT ON (p.user_id) p.user_id, l.github_path
      FROM project_submissions p
      JOIN lessons l ON l.id = p.lesson_id
      WHERE p.is_approved = true
      ORDER BY p.user_id, p.created_at DESC
      ) l ON u.id = l.user_id
      LEFT JOIN (
      SELECT
      referrers.email,
      COUNT(*) AS total_referrals
      FROM users referred
      JOIN users referrers ON referred.referrer_email = referrers.email
      GROUP BY referrers.email
      ) r ON u.email = r.email
      LEFT JOIN admin_users au ON u.email = au.email
      WHERE u.monkcoins > 0
      AND (au.role IS NULL OR au.role NOT IN ('moderator', 'maintainer'))
      ORDER BY u.monkcoins DESC;

      SQL

      raw_results = ActiveRecord::Base.connection.exec_query(sql)
      monkcoins_array = raw_results.map { |row| OpenStruct.new(row) }

      @pagy, @monkcoins = pagy_array(monkcoins_array)


    end

    def project_leaderboard

          sql = <<-SQL

            SELECT ps.user_id, u.username, ps.max_lesson_id, l.github_path
            FROM (
            SELECT user_id, MAX(lesson_id) AS max_lesson_id
            FROM project_submissions
            WHERE is_approved = true
            GROUP BY user_id, is_approved
            ) ps
            JOIN users u ON ps.user_id = u.id
            JOIN lessons l ON ps.max_lesson_id = l.id
            LEFT JOIN admin_users au ON u.email = au.email
            WHERE au.role IS NULL OR au.role NOT IN ('moderator', 'maintainer')
            ORDER BY ps.max_lesson_id DESC;
            SQL
            raw_results = ActiveRecord::Base.connection.exec_query(sql)
            project_leaderboard_array = raw_results.map { |row| OpenStruct.new(row) }

            @pagy, @leaderboard = pagy_array(project_leaderboard_array)

    end


    
    private

    def authorize_admin
      return if AdminUserPolicy.new(current_admin_user).delete_learner?

      redirect_to admin_learners_path, alert: 'You are not authorized to perform this action'
    end

    def authorize_for_learners

      return if AdminUserPolicy.new(current_admin_user).view_learners?

      redirect_to admin_root_path, alert: 'You are not authorized'
    end

  end
end
