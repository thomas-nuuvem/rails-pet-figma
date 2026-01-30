class CreateContactLinks < ActiveRecord::Migration[8.0]
  def change
    create_table :contact_links do |t|
      t.references :user, null: false, foreign_key: true
      t.string :platform
      t.string :value

      t.timestamps
    end
  end
end
