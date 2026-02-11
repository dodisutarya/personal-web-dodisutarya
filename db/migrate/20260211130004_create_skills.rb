class CreateSkills < ActiveRecord::Migration[8.1]
  def change
    create_table :skills do |t|
      t.string :name, null: false
      t.string :category
      t.integer :proficiency, default: 50
      t.integer :position, default: 0

      t.timestamps
    end

    add_index :skills, :category
    add_index :skills, :position
  end
end
