class CreateAnimes < ActiveRecord::Migration[8.1]
  def change
    create_table :animes do |t|
      t.string :title
      t.string :status
      t.string :genre
      t.integer :rating
      t.text :notes

      t.timestamps
    end
  end
end
