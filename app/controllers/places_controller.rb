class PlacesController < ApplicationController
  QUICK_FILTERS = [
    { label: "Praias", slug: "praia", icon: :beach },
    { label: "Restaurantes", slug: "restaurantes", icon: :restaurant },
    { label: "Parques", slug: "natureza", icon: :leaf },
    { label: "Cultura", slug: "cultura-e-arte", icon: :theater }
  ].freeze

  skip_before_action :require_authentication
  before_action :set_place, only: %i[ show ]

  def index
    @query = params[:query].to_s.strip
    @category = Category.find_by(slug: params[:category])
    @quick_filters = QUICK_FILTERS

    @places = Place.search_by_term(@query)
                   .by_category_slug(params[:category])
                   .paginate(page: params[:page], per_page: 15)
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
