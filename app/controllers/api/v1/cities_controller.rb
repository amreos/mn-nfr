class Api::V1::CitiesController < Api::V1::BaseController
  before_action :set_city, only: %i[ show update destroy ]

  # GET /api/v1/cities
  def index
    @city = current_user.city

    if @city
      # Run the simulation before sending the data back to Unity!
      @city.simulate_growth!
      @cities = [@city]
    else
      @cities = []
    end

    render json: @cities
  end

  # GET /api/v1/cities/1
  def show
    # Run the simulation here too, just in case
    @city.simulate_growth!
    render json: @city
  end

  # POST /api/v1/cities
  def create
    if current_user.city
      return render json: { error: 'You already have a city' }, status: :unprocessable_entity
    end

    @city = current_user.build_city(city_params)

    if @city.save
      render json: @city, status: :created, location: api_v1_city_url(@city)
    else
      render json: @city.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /api/v1/cities/1
  def update
    if @city.update(city_params)
      render json: @city
    else
      render json: @city.errors, status: :unprocessable_content
    end
  end

  # DELETE /api/v1/cities/1
  def destroy
    @city.destroy!
  end

  private
    def set_city
      @city = current_user.city
      
      unless @city && @city.id.to_s == params[:id].to_s
        render json: { error: 'City not found' }, status: :not_found
      end
    end

    def city_params
      params.expect(city: [ :name, :level, :population, :happiness ])
    end
end