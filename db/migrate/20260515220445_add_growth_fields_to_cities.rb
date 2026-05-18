class AddGrowthFieldsToCities < ActiveRecord::Migration[8.0]
  def change
    # Removed the dynamic default and null: false constraint for SQLite
    add_column :cities, :last_growth_calculated_at, :datetime
    
    # Integers are safe because 1 is a constant!
    add_column :cities, :game_speed_multiplier, :integer, default: 1, null: false
  end
end