module Admin
  class SuggestionsController < Admin::BaseController
    before_action :set_suggestion, only: %i[ show destroy ]

    def index
      @suggestions = Suggestion.order(created_at: :desc).paginate(page: params[:page], per_page: 20)
    end

    def show
    end

    def destroy
      @suggestion.destroy!
      redirect_to admin_suggestions_path, status: :see_other, notice: "Sugestão removida com sucesso."
    end

    private

      def set_suggestion
        @suggestion = Suggestion.find(params[:id])
      end
  end
end
