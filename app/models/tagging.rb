class Tagging < ApplicationRecord
  belongs_to :tag
  belongs_to :blog_post

  validates :tag, :blog_post, presence: true
end
