require "rails_helper"

RSpec.describe Admin::SuggestionsController, type: :request do
  let!(:user) { User.create!(email: "admin@example.com", password: "password123") }

  def sign_in
    post session_path, params: { email: user.email, password: "password123" }
  end

  describe "when not authenticated" do
    it "redirects to login" do
      get admin_suggestions_path
      expect(response).to redirect_to(new_session_path)
    end
  end

  describe "when authenticated" do
    before { sign_in }

    it "GET /admin/suggestions returns success" do
      get admin_suggestions_path
      expect(response).to have_http_status(:success)
    end

    it "GET /admin/suggestions/:id returns success" do
      suggestion = Suggestion.create!(title: "Praia Mansa", description: "Um lugar tranquilo.")
      get admin_suggestion_path(suggestion)
      expect(response).to have_http_status(:success)
    end

    it "destroys a suggestion" do
      suggestion = Suggestion.create!(title: "Praia Mansa", description: "Um lugar tranquilo.")
      expect {
        delete admin_suggestion_path(suggestion)
      }.to change(Suggestion, :count).by(-1)
      expect(response).to redirect_to(admin_suggestions_path)
    end
  end
end
