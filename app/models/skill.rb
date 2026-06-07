class Skill < ApplicationRecord
  CATEGORIES = %w[Backend Frontend DevOps AI\ &\ Automation].freeze

  validates :name, :category, :proficiency, presence: true
  validates :proficiency, numericality: { only_integer: true, greater_than_or_equal_to: 0, less_than_or_equal_to: 100 }
  validates :category, inclusion: { in: CATEGORIES }
end
