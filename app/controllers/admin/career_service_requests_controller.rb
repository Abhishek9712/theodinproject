module Admin
  class CareerServiceRequestsController < Admin::BaseController
      before_action :authorize_admin
      before_action :set_request, only: [:approve, :reject]
      
      def index
        @requests = PendingCareerServiceRequest.includes(:user, :career_service)
                                            .recent
                                            .page(params[:page])
        
        @requests = @requests.where(status: params[:status]) if params[:status].present?
      end

      def approve
        if @request.pending?
          @request.update!(
            status: 'approved'
          )
          redirect_to admin_career_service_requests_path, notice: "Request approved successfully!"
        else
          redirect_to admin_career_service_requests_path, alert: "Request cannot be approved."
        end
      end
      
      def reject
        if @request.pending?
          @request.update!(
            status: 'rejected'
          )
          redirect_to admin_career_service_requests_path, notice: "Request rejected and monkcoins refunded."
        else
          redirect_to admin_career_service_requests_path, alert: "Request cannot be rejected."
        end
      end
       
      private
      
      def set_request
        @request = PendingCareerServiceRequest.find(params[:id])
      end
      
      def authorize_admin
        redirect_to admin_root_path unless current_admin_user.core?
      end
  end
end
  