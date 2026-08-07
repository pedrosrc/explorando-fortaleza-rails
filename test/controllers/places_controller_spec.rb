require "rails_helper"

RSpec.describe PlacesController, type: :request do
  describe "GET /places" do
    it "returns success" do
      get places_path
      expect(response).to have_http_status(:success)
    end

    it "filters by search term" do
      match = Place.create!(name: "Praia do Futuro")
      other = Place.create!(name: "Mercado Central")

      get places_path(query: "Futuro")

      expect(response.body).to include(match.name)
      expect(response.body).not_to include(other.name)
    end

    it "filters by category" do
      category = Category.create!(name: "Praia", slug: "praia")
      match = Place.create!(name: "Praia do Futuro")
      match.categories << category
      other = Place.create!(name: "Mercado Central")

      get places_path(category: "praia")

      expect(response.body).to include(match.name)
      expect(response.body).not_to include(other.name)
    end
  end

  describe "GET /places/:id" do
    it "returns success for an existing place" do
      place = Place.create!(name: "Praia do Futuro")
      get place_path(place)
      expect(response).to have_http_status(:success)
    end

    it "returns not found for a missing place" do
      get place_path(id: -1)
      expect(response).to have_http_status(:not_found)
    end
  end

  describe "GET /places/random" do
    it "redirects to a place when one exists" do
      place = Place.create!(name: "Praia do Futuro")
      get random_places_path
      expect(response).to redirect_to(place_path(place))
    end

    it "redirects to the places index when none exist" do
      get random_places_path
      expect(response).to redirect_to(places_path)
    end
  end
end
