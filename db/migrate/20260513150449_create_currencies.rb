class CreateCurrencies < ActiveRecord::Migration[8.0]
  def change
    create_table :currencies do |t|
      t.references :user, null: false, foreign_key: true
      t.string :currency_type, null: false
      t.integer :amount, default: 0, null: false

      t.timestamps
    end
    add_index :currencies, [:user_id, :currency_type], unique: true
  end
end