module Api
  module V1
    class BaseController < ActionController::API
      before_action :authenticate_api_key!

      private

      def authenticate_api_key!
        token = request.headers["Authorization"]&.split(" ")&.last
        expected_token = ENV.fetch("API_KEY", "default_dev_key_123")

        unless ActiveSupport::SecurityUtils.secure_compare(token.to_s, expected_token)
          render json: { error: "Unauthorized" }, status: :unauthorized
        end
      end
    end
  end
end
