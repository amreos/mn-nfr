class Building < ApplicationRecord
  belongs_to :city
  belongs_to :building_type

  validates :level, numericality: { greater_than_or_equal_to: 1 }
  validates :x_coordinate, presence: true, numericality: { only_integer: true }
  validates :y_coordinate, presence: true, numericality: { only_integer: true }
  validates :x_coordinate, uniqueness: { 
    scope: [:city_id, :y_coordinate], 
    message: "and Y coordinate space is already occupied in this city" 
  }

  # Hook into creation to start the tax timer!
  after_create :start_tax_timer

  def collect_taxes!
    now = Time.current
    
    # Calculate how many seconds have passed since the last collection
    seconds_passed = now - last_collected_at
    hours_passed = seconds_passed / 3600.0

    # Calculate the gold earned based on the building type's stats
    # (e.g. if revenue is 10 gold per hour, and 0.5 hours passed, they get 5 gold)
    gold_earned = (hours_passed * building_type.revenue_gold_per_hour).floor

    # To make testing fun right now, let's pretend 1 minute = 1 hour!
    # Uncomment the line below for super fast test mode:
    gold_earned = ((seconds_passed / 60.0) * building_type.revenue_gold_per_hour).floor

    # We only process if there is actually gold to collect
    if gold_earned > 0
      user = city.user
      gold_currency = user.currencies.find_by(currency_type: 'gold')
      
      # Add the gold to the player's wallet and reset the building's timer
      ActiveRecord::Base.transaction do
        gold_currency.update!(amount: gold_currency.amount + gold_earned)
        self.update!(last_collected_at: now)
      end
      
      return gold_earned
    end
    
    return 0 # No gold earned yet
  end

  private

  def start_tax_timer
    self.update!(last_collected_at: Time.current)
  end
end