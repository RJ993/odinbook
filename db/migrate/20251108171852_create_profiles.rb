class CreateProfiles < ActiveRecord::Migration[8.0]
  def change
    create_table :profiles do |t|
      t.references :user, null: false, foreign_key: { to_table: :users }
      t.text :information

      t.timestamps
    end
  end
end
