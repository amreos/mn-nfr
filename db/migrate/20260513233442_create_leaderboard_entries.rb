class CreateLeaderboardEntries < ActiveRecord::Migration[8.0]
  def change
    create_table :leaderboard_entries do |t|
      t.references :user, null: false, foreign_key: true
      t.string :leaderboard_name, null: false
      t.bigint :score, default: 0, null: false
      t.datetime :last_updated_at, null: false

      t.timestamps
    end
    add_index :leaderboard_entries, [:user_id, :leaderboard_name], unique: true
    add_index :leaderboard_entries, [:leaderboard_name, :score]
  end
end