# frozen_string_literal: true

module Utils
  class SearchInputComponent < ViewComponent::Base
    def initialize(url:, placeholder: "Buscar praias, restaurantes, cultura...", value: nil, name: "query", category: nil, turbo_frame: nil)
      @url = url
      @placeholder = placeholder
      @value = value
      @name = name
      @category = category
      @turbo_frame = turbo_frame
    end
  end
end
