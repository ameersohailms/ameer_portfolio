class BlogPost < ApplicationRecord
  belongs_to :category
  has_rich_text :body
  has_many :taggings, dependent: :destroy
  has_many :tags, through: :taggings

  scope :published, -> { where('published_at <= ?', Time.current).order(published_at: :desc) }

  validates :title, :slug, :summary, :body, :category, :published_at, presence: true
  validates :slug, uniqueness: true
end
