class CreateAdRewards < ActiveRecord::Migration[8.0]
  def change
    create_table :ad_rewards do |t|
      t.references :user, null: false, foreign_key: true
      t.string :ad_type, null: false
      t.string :reward_type, null: false
      t.integer :reward_amount, null: false
      t.datetime :watched_at, null: false

      t.timestamps
    end
  end
end