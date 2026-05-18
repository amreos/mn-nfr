class City < ApplicationRecord
  belongs_to :user
  has_many :buildings, dependent: :destroy

  validates :name, presence: true
  validates :level, numericality: { greater_than_or_equal_to: 1 }
  validates :population, numericality: { greater_than_or_equal_to: 0 }
  validates :happiness, numericality: { in: 0..100 }
  validates :game_speed_multiplier, numericality: { greater_than_or_equal_to: 1 }

  # Call this method whenever we want to update the city's population/economy
  def simulate_growth!
    now = Time.current
    
    # CRITICAL FIX: Save the initial timestamp to the database so the clock actually starts ticking!
    if self.last_growth_calculated_at.nil?
      self.update!(last_growth_calculated_at: now)
      return
    end

    # Calculate real seconds passed
    seconds_passed = now - last_growth_calculated_at
    
    # Apply the game speed multiplier
    game_seconds_passed = seconds_passed * game_speed_multiplier

    # FAST TESTING: 1 "Growth Cycle" is now 30 seconds!
    growth_cycle_seconds = 30.0 
    cycles_passed = (game_seconds_passed / growth_cycle_seconds).floor

    # If at least 1 full cycle has passed, calculate babies!
    if cycles_passed > 0
      calculate_population_growth(cycles_passed)
      
      # Advance the timestamp by the exact cycles processed
      self.last_growth_calculated_at += (cycles_passed * growth_cycle_seconds / game_speed_multiplier).seconds
      self.save!
    end
  end

  private

  def calculate_population_growth(cycles)
    # 1. Figure out our Max Capacity by summing up the capacity of all our buildings
    max_capacity = buildings.joins(:building_type).sum('building_types.population_capacity')

    # 2. How many couples do we have?
    # If population is 0, we assume 1 "pioneer couple" exists magically to start the city!
    effective_pop = [self.population, 2].max
    couples = effective_pop / 2

    # 3. Calculate new babies
    new_babies = couples * cycles

    # 4. Add the babies, but don't exceed the city's maximum housing capacity!
    self.population += new_babies
    self.population = [self.population, max_capacity].min
  end
end