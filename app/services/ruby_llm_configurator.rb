class RubyLlmConfigurator
  def self.call(setting = nil)
    setting ||= AiSetting.current

    RubyLLM.configure do |config|
      config.anthropic_api_key = setting.anthropic_api_key
      config.openai_api_key = setting.openai_api_key
      config.gemini_api_key = setting.gemini_api_key
      config.deepseek_api_key = setting.deepseek_api_key
      config.default_model = setting.model if setting.model.present?
    end
  end
end
