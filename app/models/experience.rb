class Experience < ApplicationRecord
  belongs_to :company

  scope :featured, -> { where(featured: true).order(start_date: :desc) }
  scope :published, -> { where(published: true).order(start_date: :desc) }

  validates :title, :position, :start_date, :end_date, :location, :responsibilities, :tech_stack, presence: true
end
