class CreateRfcs < ActiveRecord::Migration[8.1]
  def change
    create_table :rfcs do |t|
      t.references :protocol, null: false, foreign_key: true
      t.integer :number, null: false
      t.string :title, null: false
      t.integer :year, null: false
      t.string :status, null: false
      t.text :description

      t.timestamps
    end

    add_index :rfcs, :number, unique: true
    add_index :rfcs, [:protocol_id, :number]
    add_index :rfcs, :year
  end
end
