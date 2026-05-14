class LeaderboardEntry < ApplicationRecord
  belongs_to :user

  validates :leaderboard_name, presence: true, uniqueness: { scope: :user_id }
  validates :score, numericality: { greater_than_or_equal_to: 0 }
  validates :last_updated_at, presence: true
end