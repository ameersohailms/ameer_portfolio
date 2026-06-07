class Project < ApplicationRecord
  has_many_attached :images

  scope :featured, -> { where(featured: true).order(created_at: :desc) }
  scope :published, -> { where(published: true).order(created_at: :desc) }

  validates :title, :subtitle, :description, :tech_stack, :github_url, :live_demo_url, presence: true
end
