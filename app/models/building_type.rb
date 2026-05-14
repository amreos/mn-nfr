class BuildingType < ApplicationRecord
  has_many :buildings, dependent: :restrict_with_error

  validates :name, presence: true, uniqueness: true
  validates :category, presence: true
  validates :cost_gold, :cost_wood, :cost_metal, numericality: { greater_than_or_equal_to: 0 }
  validates :revenue_gold_per_hour, :production_wood_per_hour, :production_metal_per_hour, numericality: { greater_than_or_equal_to: 0 }
  validates :population_capacity, numericality: { greater_than_or_equal_to: 0 }
  validates :happiness_effect, numericality: true # Can be negative if a building reduces happiness
  validates :max_level, numericality: { greater_than_or_equal_to: 1 }
end