class ContactMessagesController < ApplicationController
  def create
    @contact_message = ContactMessage.new(contact_message_params)

    if @contact_message.save
      ContactMailer.with(message: @contact_message).new_message.deliver_later
      redirect_to contact_path, notice: "Your message was sent successfully."
    else
      flash.now[:alert] = "Please fix the errors below and try again."
      render "pages/contact", status: :unprocessable_entity
    end
  end

  private

  def contact_message_params
    params.require(:contact_message).permit(:name, :email, :subject, :message)
  end
end
