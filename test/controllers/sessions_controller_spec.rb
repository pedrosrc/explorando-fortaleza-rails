require "rails_helper"

RSpec.describe SessionsController, type: :request do
  let!(:user) { User.create!(email: "user@example.com", password: "password123") }

  describe "GET /login" do
    it "returns success" do
      get new_session_path
      expect(response).to have_http_status(:success)
    end
  end

  describe "POST /login" do
    it "logs in with valid credentials and redirects to root" do
      post session_path, params: { email: user.email, password: "password123" }
      expect(response).to redirect_to(root_path)
    end

    it "rejects invalid credentials" do
      post session_path, params: { email: user.email, password: "wrong" }
      expect(response).to redirect_to(new_session_path)
    end
  end

  describe "DELETE /logout" do
    it "logs out and redirects to login" do
      post session_path, params: { email: user.email, password: "password123" }
      delete destroy_session_path
      expect(response).to redirect_to(new_session_path)
    end
  end
end
