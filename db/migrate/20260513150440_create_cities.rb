class CreateCities < ActiveRecord::Migration[8.0]
  def change
    create_table :cities do |t|
      t.references :user, null: false, foreign_key: true
      t.string :name, null: false
      t.integer :level, default: 1, null: false
      t.integer :population, default: 0, null: false
      t.integer :happiness, default: 50, null: false

      t.timestamps
    end
  end
end