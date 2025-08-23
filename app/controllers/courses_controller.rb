class CoursesController < ApplicationController
  before_action :set_cache_control_header_to_no_store

  def show
    @path = Path.find(params[:path_id])
    @course = @path.courses.friendly.find(params[:id])
    @sections = @course.sections.includes(:lessons)

    # Add leaderboard data for courses that should have leaderboards
    if ["foundations", "data-engineering", "python-backend"].include?(@course.slug)
      @leaderboard = fetch_leaderboard_data(@course)
    end

    mark_completed_lessons
  end

  private

  def fetch_leaderboard_data(course)
    sql = <<-SQL
      SELECT
        u.username,
        COUNT(ps.id) * 100 AS points
      FROM project_submissions ps
      JOIN lessons l ON ps.lesson_id = l.id
      JOIN users u ON ps.user_id = u.id
      LEFT JOIN admin_users au ON u.email = au.email
      WHERE l.course_id = #{course.id}
        AND l.is_project = TRUE
        AND ps.is_approved = TRUE
        AND (au.role IS NULL OR au.role NOT IN ('moderator', 'maintainer'))
      GROUP BY u.id, u.username
      ORDER BY points DESC;
    SQL

    raw_results = ActiveRecord::Base.connection.exec_query(sql)
    results = raw_results.map { |row| OpenStruct.new(row) }

    results

  end

  def mark_completed_lessons
    return if current_user.nil?

    Courses::MarkCompletedLessons.call(
      user: current_user,
      lessons: @sections.flat_map(&:lessons)
    )
  end
end
