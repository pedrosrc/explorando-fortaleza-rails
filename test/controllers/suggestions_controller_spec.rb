require "rails_helper"

RSpec.describe SuggestionsController, type: :request do
  describe "POST /suggestions" do
    it "creates a suggestion with valid params and renders the success turbo stream" do
      expect {
        post suggestions_path, params: { suggestion: { title: "Praia Mansa", description: "Um lugar tranquilo." } }
      }.to change(Suggestion, :count).by(1)
      expect(response).to have_http_status(:success)
      expect(response.media_type).to eq("text/vnd.turbo-stream.html")
      expect(response.body).to include("suggestion_card")
      expect(response.body).to include("Sugestão enviada com sucesso!")
    end

    it "does not create a suggestion with invalid params and re-renders the form with errors" do
      expect {
        post suggestions_path, params: { suggestion: { title: "", description: "" } }
      }.not_to change(Suggestion, :count)
      expect(response).to have_http_status(:unprocessable_entity)
      expect(response.body).to include("suggestion_card")
      expect(response.body).to include("can&#39;t be blank")
    end
  end
end
