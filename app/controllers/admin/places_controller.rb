module Admin
  class PlacesController < Admin::BaseController
    before_action :set_place, only: %i[ show edit update destroy ]

    def index
      @places = Place.paginate(page: params[:page], per_page: 20)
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
        redirect_to admin_place_path(@place), notice: "Place criado com sucesso."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def update
      if @place.update(place_params)
        redirect_to admin_place_path(@place), notice: "Place atualizado com sucesso."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @place.destroy!
      redirect_to admin_places_path, status: :see_other, notice: "Place removido com sucesso."
    end

    private

      def set_place
        @place = Place.find(params[:id])
      end

      def place_params
        params.expect(place: [ :name, :description, :content, :address, :latitude, :longitude,
        :cover_image, gallery_images: [], category_ids: [] ])
      end
  end
end
