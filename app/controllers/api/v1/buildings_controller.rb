class Api::V1::BuildingsController < Api::V1::BaseController
  before_action :set_city
  before_action :set_building, only: %i[ show update destroy ]

  # GET /api/v1/buildings
  def index
    @buildings = @city ? @city.buildings : []
    render json: @buildings
  end
  def cheat_gold
    gold = current_user.currencies.find_or_create_by(currency_type: 'gold')
    gold.update(amount: gold.amount + 100)
    render json: { message: "Cheat successful!" }, status: :ok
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

    # 1. Find out how much this specific building costs
    building_type = BuildingType.find_by(id: building_params[:building_type_id])
    cost = building_type ? building_type.cost_gold : 0

    # 2. Check the player's wallet
    gold_currency = current_user.currencies.find_by(currency_type: 'gold')

    if gold_currency.nil? || gold_currency.amount < cost
      return render json: { error: "Not enough gold! This costs #{cost}." }, status: :unprocessable_entity
    end

    @building = @city.buildings.build(building_params)

    # 3. Database Transaction: Only take the money if the building successfully saves!
    ActiveRecord::Base.transaction do
      if @building.save
        # Deduct the gold!
        gold_currency.update!(amount: gold_currency.amount - cost)
        
        render json: @building, status: :created, location: api_v1_building_url(@building)
      else
        # If it fails (like an overlapping building), cancel the transaction so they keep their money!
        render json: @building.errors, status: :unprocessable_content
        raise ActiveRecord::Rollback
      end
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
# POST /api/v1/buildings/1/collect
def collect
    # SAFETY CHECK: If the building doesn't exist, tell Unity and stop!
    if @building.nil?
      return render json: { error: "Building not found" }, status: :not_found
    end

    @building.collect_taxes!
    
    render json: { 
      message: "Taxes collected!",
      building: @building,
      gold_collected: @building.city.user.currencies.find_by(currency_type: 'gold').amount
    }, status: :ok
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

    def building_params
      params.expect(building: [ :building_type_id, :level, :x_coordinate, :y_coordinate, :last_collected_at, :construction_finishes_at ])
    end
end