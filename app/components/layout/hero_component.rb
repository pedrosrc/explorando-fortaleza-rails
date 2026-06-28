# frozen_string_literal: true

module Layout
  class HeroComponent < ViewComponent::Base
    def initialize(
      title: "Descubra o melhor de Fortaleza",
      subtitle: "O seu guia definitivo para as praias paradisíacas, cultura vibrante e a gastronomia inesquecível da capital cearense",
      search_url: "/"
    )
      @title = title
      @subtitle = subtitle
      @search_url = search_url
    end
  end
end
