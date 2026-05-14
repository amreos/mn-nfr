class LeaderboardEntriesController < ApplicationController
  before_action :set_leaderboard_entry, only: %i[ show update destroy ]

  # GET /leaderboard_entries
  def index
    @leaderboard_entries = LeaderboardEntry.all

    render json: @leaderboard_entries
  end

  # GET /leaderboard_entries/1
  def show
    render json: @leaderboard_entry
  end

  # POST /leaderboard_entries
  def create
    @leaderboard_entry = LeaderboardEntry.new(leaderboard_entry_params)

    if @leaderboard_entry.save
      render json: @leaderboard_entry, status: :created, location: @leaderboard_entry
    else
      render json: @leaderboard_entry.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /leaderboard_entries/1
  def update
    if @leaderboard_entry.update(leaderboard_entry_params)
      render json: @leaderboard_entry
    else
      render json: @leaderboard_entry.errors, status: :unprocessable_content
    end
  end

  # DELETE /leaderboard_entries/1
  def destroy
    @leaderboard_entry.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_leaderboard_entry
      @leaderboard_entry = LeaderboardEntry.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def leaderboard_entry_params
      params.expect(leaderboard_entry: [ :user_id, :leaderboard_name, :score, :last_updated_at ])
    end
end
