class User < ApplicationRecord
  include Devise::JWT::RevocationStrategies::JTIMatcher

  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :jwt_authenticatable, jwt_revocation_strategy: self

  has_one :city, dependent: :destroy
  has_many :resources, dependent: :destroy
  has_many :currencies, dependent: :destroy
  has_many :ad_rewards, dependent: :destroy
  has_many :leaderboard_entries, dependent: :destroy

  validates :username, presence: true, uniqueness: true
end