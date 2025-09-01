class CareerServicesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_career_service, only: [:show, :request_service]
  
  def index
    @available_services = CareerService.available.order(:cost_in_monkcoins)
    @coming_soon_services = CareerService.coming_soon.order(:cost_in_monkcoins)
    @pending_service_ids = PendingCareerServiceRequest
    .where(user_id: current_user.id, status: :pending)
    .pluck(:career_service_id)
    .to_set
  end
  
  def show
    redirect_to career_services_path unless @career_service.available?
  end
  
  def request_service
    unless current_user.can_afford?(@career_service)
      redirect_to career_services_path, alert: "Insufficient monkcoins. You need #{@career_service.cost_in_monkcoins} monkcoins."
      return
    end
    
    if current_user.deduct_monkcoins!(@career_service.cost_in_monkcoins)
      @request = create_service_request
      
      if @request.persisted?
        redirect_to career_services_path, notice: "Your #{@career_service.name} request has been submitted successfully!"
      else
        # Refund monkcoins if request creation failed
        current_user.increment!(:monkcoins, @career_service.cost_in_monkcoins)
        redirect_to career_services_path, alert: "There was an error processing your request. Please try again."
      end
    else
      redirect_to career_services_path, alert: "Insufficient monkcoins."
    end
  end
  
  private
  
  def set_career_service
    @career_service = CareerService.find(params[:id])
    rescue ActiveRecord::RecordNotFound
    redirect_to career_services_path, alert: "Service not found."
  end
  
  def create_service_request
    current_user.pending_career_service_requests.create!(
      career_service: @career_service,
      monkcoins_deducted: @career_service.cost_in_monkcoins
    )
  end
  
  
end
