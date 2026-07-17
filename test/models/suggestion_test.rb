require "test_helper"

class SuggestionTest < ActiveSupport::TestCase
  test "invalid without a title" do
    suggestion = Suggestion.new(title: nil, description: "Descrição")
    assert_not suggestion.valid?
  end

  test "invalid without a description" do
    suggestion = Suggestion.new(title: "Praia Mansa", description: nil)
    assert_not suggestion.valid?
  end

  test "valid with title and description" do
    suggestion = Suggestion.new(title: "Praia Mansa", description: "Um lugar tranquilo para relaxar.")
    assert suggestion.valid?
  end
end
