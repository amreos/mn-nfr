require "test_helper"

class AdRewardsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @ad_reward = ad_rewards(:one)
  end

  test "should get index" do
    get ad_rewards_url, as: :json
    assert_response :success
  end

  test "should create ad_reward" do
    assert_difference("AdReward.count") do
      post ad_rewards_url, params: { ad_reward: { ad_type: @ad_reward.ad_type, reward_amount: @ad_reward.reward_amount, reward_type: @ad_reward.reward_type, user_id: @ad_reward.user_id, watched_at: @ad_reward.watched_at } }, as: :json
    end

    assert_response :created
  end

  test "should show ad_reward" do
    get ad_reward_url(@ad_reward), as: :json
    assert_response :success
  end

  test "should update ad_reward" do
    patch ad_reward_url(@ad_reward), params: { ad_reward: { ad_type: @ad_reward.ad_type, reward_amount: @ad_reward.reward_amount, reward_type: @ad_reward.reward_type, user_id: @ad_reward.user_id, watched_at: @ad_reward.watched_at } }, as: :json
    assert_response :success
  end

  test "should destroy ad_reward" do
    assert_difference("AdReward.count", -1) do
      delete ad_reward_url(@ad_reward), as: :json
    end

    assert_response :no_content
  end
end
