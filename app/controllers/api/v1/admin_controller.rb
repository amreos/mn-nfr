module Api
  module V1
    class AdminController < ApplicationController
      # Remove authenticate_user! temporarily just to test if the cheat works, 
      # or leave it if your Devise-JWT is already passing the token correctly!
      # before_action :authenticate_user! 

      def cheat_gold
        # Safety check: ensure current_user exists
        if current_user.nil?
          return render json: { error: "You must be logged in to cheat!" }, status: :unauthorized
        end

        gold = current_user.currencies.find_or_create_by(currency_type: 'gold')
        gold.update(amount: gold.amount + 100)
        
        render json: { message: "Cheat successful! +100 Gold" }, status: :ok
      end
    end
  end
end