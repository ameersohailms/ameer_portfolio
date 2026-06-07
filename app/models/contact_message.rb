class ContactMessage < ApplicationRecord
  enum :status, { pending: 'pending', reviewed: 'reviewed', archived: 'archived' }, prefix: true

  validates :name, :email, :subject, :message, presence: true
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }

  before_validation :default_status, on: :create

  private

  def default_status
    self.status ||= 'pending'
  end
end
