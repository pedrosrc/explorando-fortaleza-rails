class AiSetting < ApplicationRecord
  PROVIDERS = %w[anthropic openai gemini deepseek].freeze
  PROVIDER_LABELS = { "anthropic" => "Anthropic", "openai" => "OpenAI", "gemini" => "Gemini", "deepseek" => "DeepSeek" }.freeze

  encrypts :anthropic_api_key
  encrypts :openai_api_key
  encrypts :gemini_api_key
  encrypts :deepseek_api_key

  validates :provider, inclusion: { in: PROVIDERS }, allow_nil: true

  after_commit :reconfigure_ruby_llm
  def self.current
    first_or_create!
  end

  def api_key_for(provider_name)
    public_send("#{provider_name}_api_key")
  end

  private

  def reconfigure_ruby_llm
    RubyLlmConfigurator.call(self)
  end
end
