require "rails_helper"

RSpec.describe Place, type: :model do
  it "has many categories through place_categories" do
    expect(Place.reflect_on_association(:categories).macro).to eq(:has_many)
    expect(Place.reflect_on_association(:categories).options[:through]).to eq(:place_categories)
  end

  it "destroys dependent place_categories when destroyed" do
    place = Place.create!(name: "Praia do Futuro")
    category = Category.create!(name: "Praia", slug: "praia")
    place.categories << category

    expect { place.destroy }.to change(PlaceCategory, :count).by(-1)
  end

  describe ".search_by_term" do
    it "matches places by name or description" do
      match = Place.create!(name: "Praia do Futuro", description: "Barracas estruturadas")
      other = Place.create!(name: "Mercado Central", description: "Artesanato cearense")

      expect(Place.search_by_term("futuro")).to include(match)
      expect(Place.search_by_term("futuro")).not_to include(other)
    end

    it "returns all places when the term is blank" do
      Place.create!(name: "Praia do Futuro")
      expect(Place.search_by_term(nil).count).to eq(Place.count)
    end
  end

  describe ".by_category_slug" do
    it "matches places associated with the given category slug" do
      category = Category.create!(name: "Praia", slug: "praia")
      match = Place.create!(name: "Praia do Futuro")
      match.categories << category
      other = Place.create!(name: "Mercado Central")

      expect(Place.by_category_slug("praia")).to include(match)
      expect(Place.by_category_slug("praia")).not_to include(other)
    end

    it "returns all places when the slug is blank" do
      Place.create!(name: "Praia do Futuro")
      expect(Place.by_category_slug(nil).count).to eq(Place.count)
    end
  end
end
