require "rails_helper"

RSpec.describe Admin::AiSettingsController, type: :request do
  let!(:user) { User.create!(email: "admin@example.com", password: "password123") }

  def sign_in
    post session_path, params: { email: user.email, password: "password123" }
  end

  describe "when not authenticated" do
    it "redirects to login" do
      get edit_admin_ai_settings_path
      expect(response).to redirect_to(new_session_path)
    end
  end

  describe "when authenticated" do
    before { sign_in }

    it "GET /admin/ai_settings/edit returns success" do
      get edit_admin_ai_settings_path
      expect(response).to have_http_status(:success)
    end

    it "updates the provider, model and api key" do
      patch admin_ai_settings_path, params: {
        ai_setting: { provider: "openai", model: "gpt-4o-mini", openai_api_key: "sk-test-123" }
      }

      expect(response).to redirect_to(edit_admin_ai_settings_path)
      setting = AiSetting.current
      expect(setting.provider).to eq("openai")
      expect(setting.model).to eq("gpt-4o-mini")
      expect(setting.openai_api_key).to eq("sk-test-123")
    end

    it "keeps the existing api key when the field is left blank" do
      AiSetting.current.update!(openai_api_key: "sk-existing")

      patch admin_ai_settings_path, params: {
        ai_setting: { provider: "openai", model: "gpt-4o-mini", openai_api_key: "" }
      }

      expect(AiSetting.current.openai_api_key).to eq("sk-existing")
    end

    it "rejects an unsupported provider" do
      patch admin_ai_settings_path, params: { ai_setting: { provider: "unsupported" } }

      expect(response).to have_http_status(:unprocessable_entity)
    end
  end
end
