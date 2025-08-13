class UserMailer < ApplicationMailer
  default from: 'Datamonk Team <no-reply@learn.datamonk.dev>'

  def welcome_email(user)
    send_email(user, 'Welcome to Our Platform!')
  end

  def reset_password_email(user)
    send_email(user, 'Reset Your Password')
  end

  def approval_email(user, submission)
    @submission = submission
    send_email(user, 'Your Submission Has Been Approved')
  end

  def custom_email(user, subject, message)
    @message = message
    mail(to: user.email, subject: subject)
  end

  def rejection_email(user, submission)
    @submission = submission
    send_email(user, 'Your Submission Was Rejected')
  end

  def custom_email(user, subject, message)
    @message = message
    send_email(user, subject)
  end


  private
  def send_email(user, subject)
    @user = user
    mail(to: @user.email, subject: subject)
  end
end
