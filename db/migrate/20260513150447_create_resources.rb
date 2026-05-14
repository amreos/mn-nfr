class CreateResources < ActiveRecord::Migration[8.0]
  def change
    create_table :resources do |t|
      t.references :user, null: false, foreign_key: true
      t.string :resource_type, null: false
      t.integer :amount, default: 0, null: false

      t.timestamps
    end
    add_index :resources, [:user_id, :resource_type], unique: true
  end
end