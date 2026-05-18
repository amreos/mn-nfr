class User < ApplicationRecord
  include Devise::JWT::RevocationStrategies::JTIMatcher

  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :jwt_authenticatable, jwt_revocation_strategy: self

  has_one :city, dependent: :destroy
  has_many :resources, dependent: :destroy
  has_many :currencies, dependent: :destroy
  has_many :ad_rewards, dependent: :destroy
  has_many :leaderboard_entries, dependent: :destroy

  validates :username, presence: true, uniqueness: true

  # Trigger this function automatically when a new user registers
  after_create :give_starting_economy

  private

  def give_starting_economy
    # 1. Give 100 Gold (Soft Currency)
    self.currencies.create!(currency_type: 'gold', amount: 100)
    
    # 2. Give 100 Wood (Starting Resource)
    self.resources.create!(resource_type: 'wood', amount: 100)
  end
end