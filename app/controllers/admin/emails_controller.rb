module Admin
  class EmailsController < Admin::BaseController
    def new
      @users = User.all
    end

    def send_custom
      subject = params[:subject]
      message = params[:message]
      user_ids = params[:user_ids]
      custom_email = params[:custom_email].presence 

      if custom_email
        fake_user = OpenStruct.new(email: custom_email, username: custom_email.split('@').first)
        UserMailer.custom_email(fake_user, subject, message).deliver_now
        redirect_to admin_dashboard_path, notice: "Email sent to #{custom_email}."

      elsif params[:send_to_all] == "1"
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
end
