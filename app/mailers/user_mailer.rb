class UserMailer < ApplicationMailer
  default from: 'Datamonk Team <no-reply@learn.datamonk.dev>'

  def welcome_email(user)
    setup_mail(user, 'Welcome to Our Platform!')
  end

  def reset_password_email(user)
    setup_mail(user, 'Reset Your Password')
  end

  def approval_email(user, submission)
    @submission = submission
    setup_mail(user, 'Your Submission Has Been Approved')
  end

  def rejection_email(user, submission)
    @submission = submission
    setup_mail(user, 'Your Submission Was Rejected')
  end

  def custom_email(user, subject, message)
    @message = message
    setup_mail(user, subject)
  end



  def setup_mail(user, subject)
    @user = user
    mail(to: @user.email, subject: subject)
  end
end
