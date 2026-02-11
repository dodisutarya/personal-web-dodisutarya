class CreateProjects < ActiveRecord::Migration[8.1]
  def change
    create_table :projects do |t|
      t.string :title, null: false
      t.text :description
      t.string :image_url
      t.string :live_url
      t.string :source_url
      t.string :technologies
      t.boolean :featured, default: false
      t.integer :position, default: 0

      t.timestamps
    end

    add_index :projects, :featured
    add_index :projects, :position
  end
end
