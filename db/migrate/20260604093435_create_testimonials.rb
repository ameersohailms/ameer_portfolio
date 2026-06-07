class CreateTestimonials < ActiveRecord::Migration[8.1]
  def change
    create_table :testimonials do |t|
      t.string :name
      t.string :role
      t.string :company
      t.text :quote
      t.boolean :featured

      t.timestamps
    end
  end
end
