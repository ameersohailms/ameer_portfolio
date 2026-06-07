class CreateProjects < ActiveRecord::Migration[8.1]
  def change
    create_table :projects do |t|
      t.string :title
      t.string :subtitle
      t.text :description
      t.string :github_url
      t.string :live_demo_url
      t.string :tech_stack
      t.text :challenges
      t.text :achievements
      t.boolean :featured
      t.boolean :published

      t.timestamps
    end
  end
end
