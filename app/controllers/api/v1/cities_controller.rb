class Api::V1::CitiesController < Api::V1::BaseController
  before_action :set_city, only: %i[ show update destroy ]

  # GET /cities
  def index
    # A user only has one city, but index expects a collection
    @cities = [current_user.city].compact

    render json: @cities
  end

  # GET /cities/1
  def show
    render json: @city
  end

  # POST /cities
  def create
    # Build the city securely associated with the current user
    @city = current_user.build_city(city_params)

    if @city.save
      render json: @city, status: :created, location: api_v1_city_url(@city)
    else
      render json: @city.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /cities/1
  def update
    if @city.update(city_params)
      render json: @city
    else
      render json: @city.errors, status: :unprocessable_content
    end
  end

  # DELETE /cities/1
  def destroy
    @city.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_city
      @city = current_user.city
      
      # Ensure the city exists and matches the requested ID
      unless @city && @city.id.to_s == params[:id].to_s
        render json: { error: 'City not found' }, status: :not_found
      end
    end

    # Only allow a list of trusted parameters through.
    def city_params
      # Removed :user_id to prevent players from creating cities for other users
      params.expect(city: [ :name, :level, :population, :happiness ])
    end
end