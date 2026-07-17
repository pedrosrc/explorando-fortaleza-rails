class SuggestionsController < ApplicationController
  skip_before_action :require_authentication

  def create
    @suggestion = Suggestion.new(suggestion_params)
    if @suggestion.save
      render turbo_stream: turbo_stream.replace("suggestion_card", partial: "suggestions/success")
    else
      render turbo_stream: turbo_stream.replace("suggestion_card", partial: "suggestions/form", locals: { suggestion: @suggestion }),
             status: :unprocessable_entity
    end
  end

  private

  def suggestion_params
    params.expect(suggestion: [ :title, :description ])
  end
end
