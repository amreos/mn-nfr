class Api::V1::ResourcesController < Api::V1::BaseController
  before_action :set_resource, only: %i[ show update destroy ]

  # GET /api/v1/resources
  def index
    @resources = current_user.resources

    render json: @resources
  end

  # GET /api/v1/resources/1
  def show
    render json: @resource
  end

  # POST /api/v1/resources
  def create
    @resource = current_user.resources.build(resource_params)

    if @resource.save
      render json: @resource, status: :created, location: api_v1_resource_url(@resource)
    else
      render json: @resource.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /api/v1/resources/1
  def update
    if @resource.update(resource_params)
      render json: @resource
    else
      render json: @resource.errors, status: :unprocessable_content
    end
  end

  # DELETE /api/v1/resources/1
  def destroy
    @resource.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_resource
      @resource = current_user.resources.find_by(id: params[:id])
      
      unless @resource
        render json: { error: 'Resource not found' }, status: :not_found
      end
    end

    # Only allow a list of trusted parameters through. Removed :user_id for security.
    def resource_params
      params.expect(resource: [ :resource_type, :amount ])
    end
end