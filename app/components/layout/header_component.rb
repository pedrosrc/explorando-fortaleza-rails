# frozen_string_literal: true

module Layout
  class HeaderComponent < ViewComponent::Base
    # Links de navegação principal
    NAVIGATION_LINKS = [
      { label: "Explorar", path: "/", active_path: "/" }
    ].freeze

    def initialize(current_page: nil)
      @current_page = current_page
    end

    private

    def nav_links
      NAVIGATION_LINKS
    end

    def active_link?(path)
      @current_page == path
    end
  end
end
