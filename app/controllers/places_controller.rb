class PlacesController < ApplicationController
  before_action :set_place, only: %i[ show ]

  def index
    @places = Place.paginate(page: params[:page], per_page: 15)
  end

  def show
  end

  private

    def set_place
      @place = Place.find(params[:id])
    end
end
