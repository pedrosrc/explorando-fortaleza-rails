require "test_helper"

class AiSettingTest < ActiveSupport::TestCase
  test "current returns a singleton record" do
    setting = AiSetting.current
    assert_equal setting.id, AiSetting.current.id
    assert_equal 1, AiSetting.count
  end

  test "invalid with an unsupported provider" do
    setting = AiSetting.new(provider: "unsupported")
    assert_not setting.valid?
  end

  test "valid with a supported provider" do
    setting = AiSetting.new(provider: "openai")
    assert setting.valid?
  end

  test "encrypts api keys at rest" do
    setting = AiSetting.current
    setting.update!(openai_api_key: "sk-test-123")

    raw_value = ActiveRecord::Base.connection.select_value(
      "SELECT openai_api_key FROM ai_settings WHERE id = #{setting.id}"
    )

    assert_not_equal "sk-test-123", raw_value
    assert_equal "sk-test-123", setting.reload.openai_api_key
  end
end
