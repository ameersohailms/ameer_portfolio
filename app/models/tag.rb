class Tag < ApplicationRecord
  has_many :taggings, dependent: :destroy
  has_many :blog_posts, through: :taggings

  validates :name, presence: true, uniqueness: true
end
