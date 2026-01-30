class CreateUsers < ActiveRecord::Migration[8.0]
  def change
    create_table :users do |t|
      t.string :name
      t.string :email
      t.string :profile_image
      t.string :state
      t.string :municipality

      t.timestamps
    end
  end
end
