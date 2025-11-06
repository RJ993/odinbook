class CreateLikes < ActiveRecord::Migration[8.0]
  def change
    create_table :likes do |t|
      t.references :supporter, null: false, foreign_key: { to_table: :users }
      t.references :liked_post, null: false, foreign_key: { to_table: :posts }

      t.timestamps
    end
  end
end
