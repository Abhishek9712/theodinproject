module Admin
  class ApprovalsController < Admin::BaseController
    before_action :authorize_admin
    before_action :set_resource, only: %i[approve reject show]

    def index
      if params[:type] == "career_service"
        requests = PendingCareerServiceRequest.includes(:user, :career_service).recent
        requests = requests.where(status: params[:status]) if params[:status] == 'pending'
        @pagy, @requests = pagy(requests, items: 20)
        render :_career_index
      else
        submissions = ProjectSubmission.recent
        submissions = submissions.where(is_approved: nil) if params[:status] == 'pending'
        @pagy, @submissions = pagy(submissions, items: 20)
      end
    end

    def approve
      if @submissions.is_a?(ProjectSubmission)
        approve_submission(@submissions)
      elsif @requests.is_a?(PendingCareerServiceRequest)
        approve_career_request(@requests)
      end
    end

    def reject
      if @submissions.is_a?(ProjectSubmission)
        reject_submission(@submissions)
      elsif @requests.is_a?(PendingCareerServiceRequest)
        reject_career_request(@requests)
      end
    end

    private

    def set_resource
      if params[:type] == "career_service"
        @requests = PendingCareerServiceRequest.find(params[:id])
      else
        @submissions= ProjectSubmission.find(params[:id])
      end
    end

    def authorize_admin
      redirect_to admin_root_path unless current_admin_user.core?
    end

   
    def approve_submission(submission)
      submission.update!(is_approved: true)
      user = submission.user
      user.increment!(:monkcoins, 100)

      if submission.lesson_id == 2 && user.referrer_email.present?
        if (ref_user = User.find_by(email: user.referrer_email))
          ref_user.increment!(:monkcoins, 300)
        end
      end

      UserMailer.approval_email(user, submission).deliver_now
      redirect_to admin_approvals_path(status: "pending"), notice: "Submission approved!"
    end

    def reject_submission(submission)
      redirect_to admin_new_email_path(
        submission_id: submission.id,
        user_id: submission.user.id
      )
    end

    
    def approve_career_request(request)
      if request.pending?
        request.update!(status: 'approved')
        redirect_to career_services_admin_approvals_path(status: "pending"), notice: "Request approved successfully!"
      else
        redirect_to career_services_admin_approvals_path(status: "pending"), alert: "Request cannot be approved."
      end
    end
    
    def reject_career_request(request)
      if request.pending?
        request.update!(status: 'rejected')
        redirect_to career_services_admin_approvals_path(request, status: "pending"), notice: "Request rejected and monkcoins refunded."
      else
        redirect_to career_services_admin_approvals_path(request, status: "pending"), alert: "Request cannot be rejected."
      end
    end    
  end
end
