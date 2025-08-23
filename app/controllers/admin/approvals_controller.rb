module Admin
  class ApprovalsController < Admin::BaseController
    before_action :authorize_for_approval
    before_action :set_submission, only: %i[approve reject show]

    def index
      @submissions = ProjectSubmission.order(created_at: :desc)
       @pagy, @submissions = pagy(@submissions, items: 20)
    end

    def approve

      update_submission(true, 'Submission approved!')
    end


    def reject
      redirect_to admin_new_email_path(
        submission_id: @project_submission.id,
        user_id: @project_submission.user.id
      )
      
    end


    def show; end

    private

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

    def authorize_for_approval
      return if AdminUserPolicy.new(current_admin_user).view_approval?

      redirect_to admin_root_path, alert: 'You are not authorized'
    end
  end
end
