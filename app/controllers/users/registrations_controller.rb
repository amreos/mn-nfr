# frozen_string_literal: true

class Users::RegistrationsController < Devise::RegistrationsController
  respond_to :json
  before_action :configure_sign_up_params, only: [:create]
  
  # This tells Devise NOT to try and use browser session cookies for our API
  skip_before_action :verify_authenticity_token, raise: false

  private

def respond_with(resource, _opts = {})
    if resource.persisted?
      # Grab the JWT token directly from the Warden environment
      token = request.env['warden-jwt_auth.token']
      
      render json: {
        message: 'Signed up successfully.',
        user: resource,
        token: token
      }, status: :ok
    
    else
      render json: {
        message: "User couldn't be created successfully.",
        errors: resource.errors.full_messages
      }, status: :unprocessable_entity
    end
  end

  protected

  def configure_sign_up_params
    devise_parameter_sanitizer.permit(:sign_up, keys: [:username])
  end

  # CRITICAL FIX for API mode: This stops Devise from trying to save the user into a disabled browser session!
# CRITICAL FIX for API mode: Log the user in to generate the JWT, but explicitly disable sessions!
  def sign_up(resource_name, resource)
    sign_in(resource_name, resource, store: false)
  end
end