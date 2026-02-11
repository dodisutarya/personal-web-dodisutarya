class CreateContacts < ActiveRecord::Migration[8.1]
  def change
    create_table :contacts do |t|
      t.string :name, null: false
      t.string :email, null: false
      t.string :subject
      t.text :message, null: false
      t.boolean :read, default: false

      t.timestamps
    end

    add_index :contacts, :read
  end
end
