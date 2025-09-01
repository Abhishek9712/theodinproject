class CareerServiceMailer < ApplicationMailer
  default from: 'Datamonk Team <no-reply@learn.datamonk.dev>'

  def approved(request)
    @request = request
    @service = request.career_service
    send_email(@request.user, "Your #{@service.name} request has been approved!")
  end

  def rejected(request)
    @request = request
    @service = request.career_service
    send_email(@request.user, "Update on your #{@service.name} request")
  end

  def refund_processed(request)
    @request = request
    @service = request.career_service
    send_email(@request.user, "Monkcoins refund processed")
  end

  private

  def send_email(user, subject)
    @user = user
    mail(to: @user.email, subject: subject)
  end
end
