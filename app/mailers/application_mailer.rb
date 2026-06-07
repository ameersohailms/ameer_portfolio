class ApplicationMailer < ActionMailer::Base
  default from: ENV.fetch("DEFAULT_FROM_EMAIL", "noreply@ameersohail.dev")
  layout "mailer"
end
