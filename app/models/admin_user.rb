class AdminUser < ApplicationRecord
  # Admin users can sign up and manage the portfolio.
  devise :database_authenticatable,
         :recoverable, :rememberable, :validatable, :registerable

  enum :role, { admin: 0, editor: 1, viewer: 2 }

  validates :email, presence: true, uniqueness: true
  validates :role, presence: true
end
