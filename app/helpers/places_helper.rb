module PlacesHelper
  def places_index_title(query, category)
    if query.present?
      "Resultados para \"#{query}\""
    elsif category.present?
      "Resultados em #{category.name}"
    else
      "Destaques da semana"
    end
  end
end
