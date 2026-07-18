require "rails_helper"

RSpec.describe Admin::PlacesController, type: :request do
  let!(:user) { User.create!(email: "admin@example.com", password: "password123") }

  def sign_in
    post session_path, params: { email: user.email, password: "password123" }
  end

  describe "when not authenticated" do
    it "redirects to login" do
      get admin_places_path
      expect(response).to redirect_to(new_session_path)
    end
  end

  describe "when authenticated" do
    before { sign_in }

    it "GET /admin/places returns success" do
      get admin_places_path
      expect(response).to have_http_status(:success)
    end

    it "GET /admin/places/new returns success" do
      get new_admin_place_path
      expect(response).to have_http_status(:success)
    end

    it "GET /admin/places/new prefills from a suggestion when suggestion_id is given" do
      suggestion = Suggestion.create!(title: "Praia Mansa", description: "Um lugar tranquilo.")
      get new_admin_place_path(suggestion_id: suggestion.id)
      expect(response).to have_http_status(:success)
      expect(response.body).to include("Praia Mansa")
    end

    it "creates a place with valid params" do
      expect {
        post admin_places_path, params: { place: { name: "Praia do Futuro" } }
      }.to change(Place, :count).by(1)
      expect(response).to redirect_to(admin_place_path(Place.last))
    end

    it "updates a place" do
      place = Place.create!(name: "Praia do Futuro")
      patch admin_place_path(place), params: { place: { name: "Praia Nova" } }
      expect(response).to redirect_to(admin_place_path(place))
      expect(place.reload.name).to eq("Praia Nova")
    end

    it "destroys a place" do
      place = Place.create!(name: "Praia do Futuro")
      expect {
        delete admin_place_path(place)
      }.to change(Place, :count).by(-1)
      expect(response).to redirect_to(admin_places_path)
    end

    describe "POST /admin/places/generate_description" do
      it "returns generated content for a valid name" do
        allow(LocationDescriptionService).to receive(:call).with("Praia do Futuro", anything, anything)
          .and_return("Texto gerado sobre a Praia do Futuro.")

        post generate_description_admin_places_path, params: { name: "Praia do Futuro" }, as: :json

        expect(response).to have_http_status(:success)
        expect(JSON.parse(response.body)["content"]).to eq("Texto gerado sobre a Praia do Futuro.")
      end

      it "rejects a blank name" do
        post generate_description_admin_places_path, params: { name: "" }, as: :json

        expect(response).to have_http_status(:unprocessable_entity)
      end

      it "returns an error when generation fails" do
        allow(LocationDescriptionService).to receive(:call).and_raise(StandardError, "boom")

        post generate_description_admin_places_path, params: { name: "Praia do Futuro" }, as: :json

        expect(response).to have_http_status(:unprocessable_entity)
        expect(JSON.parse(response.body)["error"]).to be_present
      end
    end
  end
end
