class Testimonial < ApplicationRecord
  validates :name, :role, :company, :quote, presence: true

  scope :featured, -> { where(featured: true).order(created_at: :desc) }
end
