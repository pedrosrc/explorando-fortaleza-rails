module PlacesHelper
  QUICK_FILTER_ICON_PATHS = {
    beach: "M12 3v2m0 4v2m0 4v2m0 4v2M4 10c1.5-1 3-1 4.5 0s3 1 4.5 0 3-1 4.5 0 3 1 4.5 0M3 21h18",
    restaurant: "M8.25 3v6.75A2.25 2.25 0 006 12v0m2.25-9v6.75A2.25 2.25 0 0110.5 12v0M6 12v9m4.5-9v9m6.75-18v18",
    leaf: "M12 21c-4.97 0-9-4.03-9-9 0-4.5 6-9 9-11 3 2 9 6.5 9 11 0 4.97-4.03 9-9 9zm0 0v-7",
    theater: "M9.75 9.75a3 3 0 116 0v.75c0 1.243-1.007 2.25-2.25 2.25h-1.5A2.25 2.25 0 019.75 10.5v-.75zM4.5 19.5c0-3.5 3-6 7.5-6s7.5 2.5 7.5 6"
  }.freeze

  def places_index_title(query, category)
    if query.present?
      "Resultados para \"#{query}\""
    elsif category.present?
      "Resultados em #{category.name}"
    else
      "Destaques da semana"
    end
  end

  def quick_filter_icon(icon_name)
    path = QUICK_FILTER_ICON_PATHS.fetch(icon_name)

    content_tag(:svg, xmlns: "http://www.w3.org/2000/svg", class: "h-4 w-4", fill: "none", viewBox: "0 0 24 24", stroke: "currentColor", "stroke-width": 2) do
      content_tag(:path, nil, "stroke-linecap": "round", "stroke-linejoin": "round", d: path)
    end
  end
end
