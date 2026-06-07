class Company < ApplicationRecord
  has_many :experiences, dependent: :destroy
  has_one_attached :logo

  validates :name, presence: true, uniqueness: true
  validates :location, :website, presence: true
end
