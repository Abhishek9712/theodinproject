module Admin
  class EmailsController < Admin::BaseController
    before_action :authorize_for_emails
    def new
      @users = User.all

      if params[:submission_id] && params[:user_id]
        @submission = ProjectSubmission.find(params[:submission_id])
        @user = User.find(params[:user_id])
      end
    end

    def send_custom
      subject = params[:subject]
      message = params[:message]

      if params[:submission_id] && params[:user_id]
        user = User.find(params[:user_id])
        submission = ProjectSubmission.find(params[:submission_id])

        UserMailer.custom_email(user, subject, message).deliver_now

        submission.update(is_approved: false)

        redirect_to admin_approvals_path, notice: "Submission rejected and custom email sent."
      else

        user_ids = params[:user_ids]

        if params[:send_to_all] == "1"
          User.find_each do |user|
            UserMailer.custom_email(user, subject, message).deliver_now
          end
          redirect_to admin_dashboard_path, notice: "Email sent to all users."
        else
          User.where(id: user_ids).find_each do |user|
            UserMailer.custom_email(user, subject, message).deliver_now
          end
          redirect_to admin_dashboard_path, notice: "Email sent to selected users."
        end
      end
    end

    private

    def authorize_for_emails
      return if AdminUserPolicy.new(current_admin_user).view_emails?
      redirect_to admin_root_path, alert: 'You are not authorized'
    end
  end
end
