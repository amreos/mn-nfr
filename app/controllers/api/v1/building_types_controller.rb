class Api::V1::BuildingTypesController < Api::V1::BaseController
  before_action :set_building_type, only: %i[ show ]

  # GET /api/v1/building_types
  def index
    @building_types = BuildingType.all

    render json: @building_types
  end

  # GET /api/v1/building_types/1
  def show
    render json: @building_type
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_building_type
      @building_type = BuildingType.find_by(id: params[:id])
      
      unless @building_type
        render json: { error: 'Building type not found' }, status: :not_found
      end
    end
end