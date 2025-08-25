class CreateBlogs < ActiveRecord::Migration[7.1]
  def change
    create_table :blogs do |t|
      t.string :title
      t.string :slug
      t.text :content
      t.boolean :published
      t.datetime :published_at
      t.references :admin_user, null: false, foreign_key: true

      t.timestamps
    end
    add_index :blogs, :slug, unique: true
  end
end
