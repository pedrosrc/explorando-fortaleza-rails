# frozen_string_literal: true

module Layout
  class HeroComponent < ViewComponent::Base
    def initialize(
      title: "Descubra o melhor de Fortaleza",
      subtitle: "O seu guia definitivo para as praias paradisíacas, cultura vibrante e a gastronomia inesquecível da capital cearense",
      search_url: "/",
      search_value: nil,
      search_category: nil,
      search_turbo_frame: nil
    )
      @title = title
      @subtitle = subtitle
      @search_url = search_url
      @search_value = search_value
      @search_category = search_category
      @search_turbo_frame = search_turbo_frame
    end
  end
end
