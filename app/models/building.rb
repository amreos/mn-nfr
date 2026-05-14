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
end