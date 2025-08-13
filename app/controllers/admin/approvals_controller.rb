module Admin
  class ApprovalsController < Admin::BaseController
    before_action :authorize_admin
    before_action :set_submission, only: %i[approve reject show]

    def index
      @submissions = ProjectSubmission.order(created_at: :desc)
       @pagy, @submissions = pagy(@submissions, items: 20)
    end

    def approve

      update_submission(true, 'Submission approved!')
    end

    def custom_reject_form
      @project_submission = ProjectSubmission.find(params[:id])
    end

    def send_custom_rejection
      @project_submission = ProjectSubmission.find(params[:id])
      user = @project_submission.user
      subject = "Project Submission Rejection"
      message = params[:message]

      @project_submission.update(is_approved: false)

      UserMailer.custom_email(user, subject, message).deliver_now
      redirect_to admin_approvals_path, notice: "Custom rejection email sent to #{user.email}."
    end

    def reject
      update_submission(false, 'Submission rejected!')
    end

    def show; end

    private

    def authorize_admin
      return if current_admin_user.core?

      redirect_to admin_learners_path, alert: 'You are not authorized to perform this action'
    end

    def set_submission
      @project_submission = ProjectSubmission.find(params[:id])
    end

    def update_submission(status, message)
      @project_submission.update(is_approved: status)

      if status
        user = @project_submission.user
        user.increment!(:monkcoins, 10)

        if @project_submission.lesson_id == 2 && user.referrer_email.present?
          referring_user = User.find_by(email: user.referrer_email)
          referring_user.increment!(:monkcoins, 50) if referring_user
        end

        UserMailer.approval_email(@project_submission.user, @project_submission).deliver_now

      else
        UserMailer.rejection_email(@project_submission.user, @project_submission).deliver_now
      end

      redirect_to admin_approvals_path, notice: message
    end

  end
end
