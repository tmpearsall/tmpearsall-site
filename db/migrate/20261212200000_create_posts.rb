class CreatePosts < ActiveRecord::Migration[8.1]
  def change
    create_table :posts do |t|
      t.string :title, null: false
      t.string :slug, null: false
      t.text :summary
      t.text :body, null: false
      t.string :status, null: false, default: "draft"
      t.datetime :published_at
      t.string :image_url
      t.string :author, null: false, default: "Troy M. Pearsall"
      t.timestamps
    end
    add_index :posts, :slug, unique: true
    add_index :posts, %i[status published_at]
  end
end
