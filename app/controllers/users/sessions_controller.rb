# frozen_string_literal: true

class Users::SessionsController < Devise::SessionsController
  respond_to :json
  
  # This tells Devise NOT to try and use browser session cookies for our API
  skip_before_action :verify_authenticity_token, raise: false

  private

  def respond_with(current_user, _opts = {})
    # Grab the JWT token directly from the Warden environment
    token = request.env['warden-jwt_auth.token']
    
    render json: {
      message: 'Logged in successfully.',
      user: current_user,
      token: token # This is the crucial line for Unity!
    }, status: :ok
  end

  def respond_to_on_destroy
    if current_user
      render json: {
        message: 'Logged out successfully.'
      }, status: :ok
    else
      render json: {
        message: "Couldn't find an active session."
      }, status: :unauthorized
    end
  end
end