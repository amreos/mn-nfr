require "test_helper"

class LeaderboardEntriesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @leaderboard_entry = leaderboard_entries(:one)
  end

  test "should get index" do
    get leaderboard_entries_url, as: :json
    assert_response :success
  end

  test "should create leaderboard_entry" do
    assert_difference("LeaderboardEntry.count") do
      post leaderboard_entries_url, params: { leaderboard_entry: { last_updated_at: @leaderboard_entry.last_updated_at, leaderboard_name: @leaderboard_entry.leaderboard_name, score: @leaderboard_entry.score, user_id: @leaderboard_entry.user_id } }, as: :json
    end

    assert_response :created
  end

  test "should show leaderboard_entry" do
    get leaderboard_entry_url(@leaderboard_entry), as: :json
    assert_response :success
  end

  test "should update leaderboard_entry" do
    patch leaderboard_entry_url(@leaderboard_entry), params: { leaderboard_entry: { last_updated_at: @leaderboard_entry.last_updated_at, leaderboard_name: @leaderboard_entry.leaderboard_name, score: @leaderboard_entry.score, user_id: @leaderboard_entry.user_id } }, as: :json
    assert_response :success
  end

  test "should destroy leaderboard_entry" do
    assert_difference("LeaderboardEntry.count", -1) do
      delete leaderboard_entry_url(@leaderboard_entry), as: :json
    end

    assert_response :no_content
  end
end
