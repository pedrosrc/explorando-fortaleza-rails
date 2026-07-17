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
end
