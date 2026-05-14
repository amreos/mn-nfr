class CreateBuildings < ActiveRecord::Migration[8.0]
  def change
    create_table :buildings do |t|
      t.references :city, null: false, foreign_key: true
      t.references :building_type, null: false, foreign_key: true
      t.integer :level, default: 1, null: false
      t.integer :x_coordinate, null: false
      t.integer :y_coordinate, null: false
      t.datetime :last_collected_at
      t.datetime :construction_finishes_at

      t.timestamps
    end
    add_index :buildings, [:city_id, :x_coordinate, :y_coordinate], unique: true, name: 'index_buildings_on_city_and_coordinates'
  end
end