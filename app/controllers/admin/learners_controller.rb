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

      sql = <<-SQL
        select distinct u.username, u.monkcoins, l.github_path
        from users u left join (select distinct on (p.user_id) p.user_id, l.github_path
        from project_submissions p join lessons l on l.id = p.lesson_id
        where p.is_approved = true
        order by p.user_id, p.created_at desc) l
        on u.id = l.user_id
        where u.monkcoins > 0
        order by u.monkcoins desc;
      SQL

      raw_results = ActiveRecord::Base.connection.exec_query(sql)
      @monkcoins = raw_results.map { |row| OpenStruct.new(row) }

    end

    def project_leaderboard

      sql = <<-SQL
        select distinct on (p.user_id) u.username, l.github_path
        from project_submissions p join lessons l on p.lesson_id = l.id
        join users u on u.id = p.user_id
        where p.is_approved = TRUE
        order by p.user_id, p.created_at desc;
      SQL

        raw_results = ActiveRecord::Base.connection.exec_query(sql)
        @leaderboard = raw_results.map { |row| OpenStruct.new(row) }
    end

    def referrals
      sql = <<-SQL
        select referrers.username, referrers.email, count(*) as total_referrals
        from users referred
        join users referrers
        on referred.referrer_email = referrers.email
        group by referrers.username, referrers.email
        order by total_referrals desc;
      SQL

       raw_results = ActiveRecord::Base.connection.exec_query(sql)
       @referrals = raw_results.map { |row| OpenStruct.new(row) }
    end

    private

    def authorize_admin
      return if AdminUserPolicy.new(current_admin_user).delete_learner?

      redirect_to admin_learners_path, alert: 'You are not authorized to perform this action'
    end
  end
end
