module Api
  module V1
    class PlacesController < BaseController
      def index
        @places = Place.all
        render json: @places, status: :ok
      end
    end
  end
end
