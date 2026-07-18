module Admin
  class AiSettingsController < Admin::BaseController
    def edit
      @ai_setting = AiSetting.current
    end

    def update
      @ai_setting = AiSetting.current

      if @ai_setting.update(ai_setting_params)
        redirect_to edit_admin_ai_settings_path, notice: "Configurações de IA atualizadas com sucesso."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    private

    def ai_setting_params
      params.expect(ai_setting: [ :provider, :model, :anthropic_api_key, :openai_api_key,
        :gemini_api_key, :deepseek_api_key ]).tap do |permitted|
        AiSetting::PROVIDERS.each do |provider|
          key = "#{provider}_api_key"
          permitted.delete(key) if permitted[key].blank?
        end
      end
    end
  end
end
