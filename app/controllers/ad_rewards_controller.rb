class AdRewardsController < ApplicationController
  before_action :set_ad_reward, only: %i[ show update destroy ]

  # GET /ad_rewards
  def index
    @ad_rewards = AdReward.all

    render json: @ad_rewards
  end

  # GET /ad_rewards/1
  def show
    render json: @ad_reward
  end

  # POST /ad_rewards
  def create
    @ad_reward = AdReward.new(ad_reward_params)

    if @ad_reward.save
      render json: @ad_reward, status: :created, location: @ad_reward
    else
      render json: @ad_reward.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /ad_rewards/1
  def update
    if @ad_reward.update(ad_reward_params)
      render json: @ad_reward
    else
      render json: @ad_reward.errors, status: :unprocessable_content
    end
  end

  # DELETE /ad_rewards/1
  def destroy
    @ad_reward.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_ad_reward
      @ad_reward = AdReward.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def ad_reward_params
      params.expect(ad_reward: [ :user_id, :ad_type, :reward_type, :reward_amount, :watched_at ])
    end
end
