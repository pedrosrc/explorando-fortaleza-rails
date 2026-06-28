# frozen_string_literal: true

module Utils
  class SearchInputComponent < ViewComponent::Base
    def initialize(url:, placeholder: "Buscar praias, restaurantes, cultura...", value: nil, name: "q")
      @url = url
      @placeholder = placeholder
      @value = value
      @name = name
    end
  end
end
