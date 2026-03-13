class CreateDirectoryEntries < ActiveRecord::Migration[8.1]
  def change
    create_table :directory_entries do |t|
      t.string :language_name
      t.string :language_code
      t.string :phone_number
      t.integer :keypress
      t.integer :display_order
      t.boolean :active, default: true

      t.timestamps
    end
  end
end
