# frozen_string_literal: true

module Layout
  class PlaceCardComponent < ViewComponent::Base
    def initialize(place:)
      @place = place
    end
  end
end
