class City < ApplicationRecord
  belongs_to :user
  has_many :buildings, dependent: :destroy

  validates :name, presence: true
  validates :level, numericality: { greater_than_or_equal_to: 1 }
  validates :population, numericality: { greater_than_or_equal_to: 0 }
  validates :happiness, numericality: { in: 0..100 }
end