class Certification < ApplicationRecord
  validates :title, :organization, :issue_date, :url, presence: true
  validates :url, format: { with: URI::DEFAULT_PARSER.make_regexp(%w[http https]), message: 'must be a valid URL' }
end
