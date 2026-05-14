class Api::V1::CurrenciesController < Api::V1::BaseController
  before_action :set_currency, only: %i[ show update destroy ]

  # GET /api/v1/currencies
  def index
    @currencies = current_user.currencies

    render json: @currencies
  end

  # GET /api/v1/currencies/1
  def show
    render json: @currency
  end

  # POST /api/v1/currencies
  def create
    @currency = current_user.currencies.build(currency_params)

    if @currency.save
      render json: @currency, status: :created, location: api_v1_currency_url(@currency)
    else
      render json: @currency.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /api/v1/currencies/1
  def update
    if @currency.update(currency_params)
      render json: @currency
    else
      render json: @currency.errors, status: :unprocessable_content
    end
  end

  # DELETE /api/v1/currencies/1
  def destroy
    @currency.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_currency
      @currency = current_user.currencies.find_by(id: params[:id])
      
      unless @currency
        render json: { error: 'Currency not found' }, status: :not_found
      end
    end

    # Only allow a list of trusted parameters through. Removed :user_id for security.
    def currency_params
      params.expect(currency: [ :currency_type, :amount ])
    end
end