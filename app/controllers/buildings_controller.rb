class BuildingsController < ApplicationController
  before_action :set_building, only: %i[ show update destroy ]

  # GET /buildings
  def index
    @buildings = Building.all

    render json: @buildings
  end

  # GET /buildings/1
  def show
    render json: @building
  end

  # POST /buildings
  def create
    @building = Building.new(building_params)

    if @building.save
      render json: @building, status: :created, location: @building
    else
      render json: @building.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /buildings/1
  def update
    if @building.update(building_params)
      render json: @building
    else
      render json: @building.errors, status: :unprocessable_content
    end
  end

  # DELETE /buildings/1
  def destroy
    @building.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_building
      @building = Building.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def building_params
      params.expect(building: [ :city_id, :building_type_id, :level, :x_coordinate, :y_coordinate, :last_collected_at, :construction_finishes_at ])
    end
end
