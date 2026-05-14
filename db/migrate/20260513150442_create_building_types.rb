class CreateBuildingTypes < ActiveRecord::Migration[8.0]
  def change
    create_table :building_types do |t|
      t.string :name, null: false
      t.string :category, null: false
      t.integer :cost_gold, default: 0, null: false
      t.integer :cost_wood, default: 0, null: false
      t.integer :cost_metal, default: 0, null: false
      t.integer :revenue_gold_per_hour, default: 0, null: false
      t.integer :production_wood_per_hour, default: 0, null: false
      t.integer :production_metal_per_hour, default: 0, null: false
      t.integer :population_capacity, default: 0, null: false
      t.integer :happiness_effect, default: 0, null: false
      t.integer :max_level, default: 1, null: false

      t.timestamps
    end
    add_index :building_types, :name, unique: true
  end
end