class CreateGames < ActiveRecord::Migration[7.2]
  def change
    create_table :games do |t|
      t.references :user, null: false, foreign_key: true
      t.integer :players
      t.integer :sides
      t.integer :dice
      t.text :transcript

      t.timestamps
    end
  end
end
