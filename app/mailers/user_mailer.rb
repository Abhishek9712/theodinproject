class UserMailer < ApplicationMailer
  default from: 'Datamonk Team <no-reply@learn.datamonk.dev>'

  def welcome_email(user)
    @user = user
    mail(to: @user.email, subject: 'Welcome to Our Platform!')
  end
  def reset_password_email(user)
    @user = user
    mail(to: @user.email, subject: 'Reset Your Password')
  end
  def approval_email(user, submission)
    @user = user
    @submission = submission
    mail(to: @user.email, subject: 'Your Submission Has Been Approved')
  end
  def rejection_email(user, submission)
      @user = user
      @submission = submission
      mail(to: @user.email, subject: 'Your Submission Was Rejected')
  end
  def custom_email(user, subject, message)
    @user = user
    @message = message
    mail(to: @user.email, subject: subject)
  end
  def custom_email(user, subject, message)
    @user = user
    @message = message
    mail(to: @user.email, subject: subject)
  end



end
