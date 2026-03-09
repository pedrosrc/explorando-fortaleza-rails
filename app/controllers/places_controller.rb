class PlacesController < ApplicationController
  before_action :set_place, only: %i[ show edit update destroy ]

  def index
    @places = Place.paginate(page: params[:page], per_page: 10)
    respond_to do |format|
      format.html
      format.json { render json: @places, status: :ok }
    end
  end

  def show
  end

  def new
    @place = Place.new
  end

  def edit
  end

  def create
    @place = Place.new(place_params)

    if @place.save
      redirect_to @place, notice: "Place was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @place.update(place_params)
      redirect_to @place, notice: "Place was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @place.destroy!

    redirect_to places_path, status: :see_other, notice: "Place was successfully destroyed."
  end

  private
    def set_place
      @place = Place.find(params[:id])
    end

    def place_params
      params.expect(place: [ :name, :description, :content, :address, :latitude, :longitude, category_ids: [] ])
    end
end
