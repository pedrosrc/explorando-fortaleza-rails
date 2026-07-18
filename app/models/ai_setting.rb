class AiSetting < ApplicationRecord
  PROVIDERS = %w[anthropic openai gemini deepseek].freeze
  PROVIDER_LABELS = { "anthropic" => "Anthropic", "openai" => "OpenAI", "gemini" => "Gemini", "deepseek" => "DeepSeek" }.freeze

  encrypts :anthropic_api_key
  encrypts :openai_api_key
  encrypts :gemini_api_key
  encrypts :deepseek_api_key

  validates :provider, inclusion: { in: PROVIDERS }, allow_nil: true
  validate :model_supported_by_provider

  after_commit :reconfigure_ruby_llm
  def self.current
    first_or_create!
  end

  def api_key_for(provider_name)
    public_send("#{provider_name}_api_key")
  end

  def self.models_for(provider_name)
    RubyLLM.models.all.select { |m| m.provider == provider_name }.map(&:id).sort
  end

  private

  def model_supported_by_provider
    return if model.blank? || provider.blank?

    unless self.class.models_for(provider).include?(model)
      errors.add(:model, "não é um modelo válido para o provedor #{PROVIDER_LABELS[provider]}")
    end
  end

  def reconfigure_ruby_llm
    RubyLlmConfigurator.call(self)
  end
end
