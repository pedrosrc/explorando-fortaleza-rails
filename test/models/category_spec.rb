require "rails_helper"

RSpec.describe Category, type: :model do
  it "has many places through place_categories" do
    expect(Category.reflect_on_association(:places).macro).to eq(:has_many)
    expect(Category.reflect_on_association(:places).options[:through]).to eq(:place_categories)
  end

  it "destroys dependent place_categories when destroyed" do
    category = Category.create!(name: "Praia", slug: "praia")
    place = Place.create!(name: "Praia do Futuro")
    category.places << place

    expect { category.destroy }.to change(PlaceCategory, :count).by(-1)
  end
end
