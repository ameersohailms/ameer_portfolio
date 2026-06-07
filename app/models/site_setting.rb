class SiteSetting < ApplicationRecord
  has_one_attached :resume

  validates :key, presence: true, uniqueness: true

  def self.fetch(key)
    find_by(key: key)&.value
  end
end
