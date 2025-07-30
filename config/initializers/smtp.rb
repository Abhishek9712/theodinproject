Rails.application.config.after_initialize do
  ActionMailer::Base.smtp_settings = {
    address: "email-smtp.us-east-1.amazonaws.com",
    port: 587,
    authentication: :plain,
    user_name: ENV['SES_SMTP_USERNAME'],
    password: ENV['SES_SMTP_PASSWORD'],,
    domain: "learn.datamonk.dev",
  }
end
