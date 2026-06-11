class CreateCharacters < ActiveRecord::Migration[8.1]
  def change
    create_table :characters do |t|
      t.references :anime, null: false, foreign_key: true
      t.string :name
      t.text :reason

      t.timestamps
    end
  end
end
