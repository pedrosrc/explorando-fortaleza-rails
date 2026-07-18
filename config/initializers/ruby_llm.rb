# config/initializers/ruby_llm.rb
require "ruby_llm"

Rails.application.config.after_initialize do
  begin
    RubyLlmConfigurator.call
  rescue ActiveRecord::NoDatabaseError, ActiveRecord::StatementInvalid, PG::ConnectionBad
  end
end
