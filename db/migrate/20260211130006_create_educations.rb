class CreateEducations < ActiveRecord::Migration[8.1]
  def change
    create_table :educations do |t|
      t.string :institution, null: false
      t.string :degree
      t.string :field
      t.date :start_date
      t.date :end_date
      t.text :description
      t.integer :position, default: 0

      t.timestamps
    end

    add_index :educations, :position
  end
end
