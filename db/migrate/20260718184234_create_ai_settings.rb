class CreateAiSettings < ActiveRecord::Migration[8.0]
  def change
    create_table :ai_settings do |t|
      t.string :provider
      t.string :model
      t.string :anthropic_api_key
      t.string :openai_api_key
      t.string :gemini_api_key
      t.string :deepseek_api_key

      t.timestamps
    end
  end
end
