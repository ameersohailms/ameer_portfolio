class CreateCertifications < ActiveRecord::Migration[8.1]
  def change
    create_table :certifications do |t|
      t.string :title
      t.string :organization
      t.date :issue_date
      t.string :url
      t.text :description

      t.timestamps
    end
  end
end
