class ContactMailer < ApplicationMailer
  def new_message
    @message = params[:message]
    mail(
      to: ENV.fetch("ADMIN_CONTACT_EMAIL", "ameersohailms@gmail.com"),
      subject: "New contact form message from #{@message.name}"
    )
  end
end
