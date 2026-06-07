class CreateAchievements < ActiveRecord::Migration[8.1]
  def change
    create_table :achievements do |t|
      t.string :title
      t.string :category
      t.text :description
      t.string :year

      t.timestamps
    end
  end
end
