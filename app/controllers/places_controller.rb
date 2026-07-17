class PlacesController < ApplicationController
  skip_before_action :require_authentication
  before_action :set_place, only: %i[ show ]

  def index
    @places = Place.paginate(page: params[:page], per_page: 15)
    @suggestion = Suggestion.new
  end

  def show
  end

  def random
    place = Place.order(Arel.sql("RANDOM()")).first
    redirect_to place ? place_path(place) : places_path
  end

  private

    def set_place
      @place = Place.find(params[:id])
    end
end
