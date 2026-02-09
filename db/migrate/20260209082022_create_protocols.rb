class CreateProtocols < ActiveRecord::Migration[8.1]
  def change
    create_table :protocols do |t|
      t.string :name, null: false
      t.string :slug, null: false
      t.text :description, null: false
      t.integer :rfc_count, default: 0, null: false

      t.timestamps
    end

    add_index :protocols, :slug, unique: true
    add_index :protocols, :name, unique: true
  end
end
