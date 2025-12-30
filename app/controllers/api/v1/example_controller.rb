module Api
  module V1
    class ExampleController < ApplicationController
      # Example endpoint that demonstrates bad request handling
      def create
        # This will trigger a bad request error if 'required_param' is missing
        required_param = params.require(:required_param)
        
        render json: { 
          success: true, 
          message: "Request successful",
          data: { received: required_param }
        }, status: :created
      end

      def invalid_json
        # This endpoint demonstrates handling of invalid JSON
        raise ActionController::BadRequest, "Invalid JSON format"
      end
    end
  end
end
