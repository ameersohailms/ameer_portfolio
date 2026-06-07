class CreateExperiences < ActiveRecord::Migration[8.1]
  def change
    create_table :experiences do |t|
      t.string :title
      t.string :position
      t.date :start_date
      t.date :end_date
      t.string :location
      t.text :responsibilities
      t.string :tech_stack
      t.boolean :featured
      t.boolean :published
      t.references :company, null: false, foreign_key: true

      t.timestamps
    end
  end
end
