class CreateAnimals < ActiveRecord::Migration[8.0]
  def change
    create_table :animals do |t|
      t.references :user, null: false, foreign_key: true
      t.string :name
      t.string :animal_type
      t.string :age
      t.string :sex
      t.string :size
      t.text :description
      t.string :state
      t.string :municipality
      t.boolean :archived, default: false, null: false

      t.timestamps
    end
  end
end
