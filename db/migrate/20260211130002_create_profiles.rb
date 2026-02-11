class CreateProfiles < ActiveRecord::Migration[8.1]
  def change
    create_table :profiles do |t|
      t.string :name, null: false
      t.string :title
      t.text :bio
      t.string :avatar_url
      t.string :email
      t.string :phone
      t.string :location
      t.string :github_url
      t.string :linkedin_url

      t.timestamps
    end
  end
end
