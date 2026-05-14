class BuildingTypesController < ApplicationController
  before_action :set_building_type, only: %i[ show update destroy ]

  # GET /building_types
  def index
    @building_types = BuildingType.all

    render json: @building_types
  end

  # GET /building_types/1
  def show
    render json: @building_type
  end

  # POST /building_types
  def create
    @building_type = BuildingType.new(building_type_params)

    if @building_type.save
      render json: @building_type, status: :created, location: @building_type
    else
      render json: @building_type.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /building_types/1
  def update
    if @building_type.update(building_type_params)
      render json: @building_type
    else
      render json: @building_type.errors, status: :unprocessable_content
    end
  end

  # DELETE /building_types/1
  def destroy
    @building_type.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_building_type
      @building_type = BuildingType.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def building_type_params
      params.expect(building_type: [ :name, :category, :cost_gold, :cost_wood, :cost_metal, :revenue_gold_per_hour, :production_wood_per_hour, :production_metal_per_hour, :population_capacity, :happiness_effect, :max_level ])
    end
end
