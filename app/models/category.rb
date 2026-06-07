class Category < ApplicationRecord
  has_many :blog_posts, dependent: :restrict_with_error

  validates :name, :slug, presence: true, uniqueness: true
end
