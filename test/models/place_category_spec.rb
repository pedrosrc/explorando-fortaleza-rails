require "rails_helper"

RSpec.describe PlaceCategory, type: :model do
  it "belongs to a place and a category" do
    place = Place.create!(name: "Praia do Futuro")
    category = Category.create!(name: "Praia", slug: "praia")
    place_category = PlaceCategory.create!(place: place, category: category)

    expect(place_category.place).to eq(place)
    expect(place_category.category).to eq(category)
  end
end
