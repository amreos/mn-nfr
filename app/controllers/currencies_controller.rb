class CurrenciesController < ApplicationController
  before_action :set_currency, only: %i[ show update destroy ]

  # GET /currencies
  def index
    @currencies = Currency.all

    render json: @currencies
  end

  # GET /currencies/1
  def show
    render json: @currency
  end

  # POST /currencies
  def create
    @currency = Currency.new(currency_params)

    if @currency.save
      render json: @currency, status: :created, location: @currency
    else
      render json: @currency.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /currencies/1
  def update
    if @currency.update(currency_params)
      render json: @currency
    else
      render json: @currency.errors, status: :unprocessable_content
    end
  end

  # DELETE /currencies/1
  def destroy
    @currency.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_currency
      @currency = Currency.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def currency_params
      params.expect(currency: [ :user_id, :currency_type, :amount ])
    end
end
