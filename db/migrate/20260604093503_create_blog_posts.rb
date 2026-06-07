class CreateBlogPosts < ActiveRecord::Migration[8.1]
  def change
    create_table :blog_posts do |t|
      t.string :title
      t.string :slug
      t.string :subtitle
      t.text :summary
      t.datetime :published_at
      t.references :category, null: false, foreign_key: true

      t.timestamps
    end
  end
end
