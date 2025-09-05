class LessonsController < ApplicationController
  before_action :set_cache_control_header_to_no_store
  before_action :authenticate_user!, only: [:show]

  def show
    @lesson = Lesson.find(params[:id])
      if @lesson.locked_for?(current_user)
        redirect_to path_course_path(@lesson.path, @lesson.course),
                    alert: 'This lesson is locked until the previous project is approved.'
        return
      end
    if user_signed_in?
      @project_submission = current_user.project_submissions.find_by(lesson: @lesson)
      Courses::MarkCompletedLessons.call(user: current_user, lessons: Array(@lesson))
    end

    

    project_name = @lesson.title
    @text = <<~TEXT.squish
      Excited to share that I’ve just completed the Project: #{project_name} as part of my learning journey with Datamonk! This project gave me hands-on experience, helping me apply what I’ve been learning in a practical way. It’s been both challenging and rewarding, and I’m really glad to see my progress step by step.

      A big shout-out to the Datamonk team – their mentorship, weekly guidance sessions, and real-world projects make the learning experience much more impactful. They also run free internship programs in Generative AI, DevOps, and Data Engineering, which I highly recommend to anyone looking to get industry-ready.

      You can explore more here 👉 https://learn.datamonk.dev
    TEXT
  end
end
