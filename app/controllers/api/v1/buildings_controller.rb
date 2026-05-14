class Api::V1::BuildingsController < Api::V1::BaseController
  before_action :set_city
  before_action :set_building, only: %i[ show update destroy ]

  # GET /api/v1/buildings
  def index
    # Return an empty array if the user hasn't created a city yet
    @buildings = @city ? @city.buildings : []

    render json: @buildings
  end

  # GET /api/v1/buildings/1
  def show
    render json: @building
  end

  # POST /api/v1/buildings
  def create
    unless @city
      return render json: { error: 'You must create a city before placing buildings' }, status: :unprocessable_entity
    end

    @building = @city.buildings.build(building_params)

    if @building.save
      render json: @building, status: :created, location: api_v1_building_url(@building)
    else
      render json: @building.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /api/v1/buildings/1
  def update
    if @building.update(building_params)
      render json: @building
    else
      render json: @building.errors, status: :unprocessable_content
    end
  end

  # DELETE /api/v1/buildings/1
  def destroy
    @building.destroy!
  end

  private
    def set_city
      @city = current_user.city
    end

    def set_building
      @building = @city.buildings.find_by(id: params[:id]) if @city
      
      unless @building
        render json: { error: 'Building not found in your city' }, status: :not_found
      end
    end

    # Removed :city_id to prevent placing buildings in another user's city
    def building_params
      params.expect(building: [ :building_type_id, :level, :x_coordinate, :y_coordinate, :last_collected_at, :construction_finishes_at ])
    end
end