# RubyLLM Integration

This project uses the [`ruby_llm`](https://rubyllm.com) gem to generate the "Sobre" (content) text of a `Place` from its name, using whichever AI provider/model the admin configures — no code changes or deploys required to switch providers.

## Components

- **`AiSetting`** (`app/models/ai_setting.rb`) — a singleton ActiveRecord model (`AiSetting.current`) that stores the active `provider`, the active `model`, and one API key column per supported provider (`anthropic_api_key`, `openai_api_key`, `gemini_api_key`, `deepseek_api_key`). The API key columns are encrypted at rest via Rails' Active Record Encryption (`encrypts`). It validates that `provider` is one of `AiSetting::PROVIDERS` and that `model` is a real model id RubyLLM recognizes for that provider.
- **`RubyLlmConfigurator`** (`app/services/ruby_llm_configurator.rb`) — pushes an `AiSetting`'s keys and default model into `RubyLLM.configure`.
- **`config/initializers/ruby_llm.rb`** — calls `RubyLlmConfigurator.call` once at boot, after the app finishes initializing (guarded so it doesn't blow up `db:create`/`db:migrate`/asset precompile before the `ai_settings` table exists).
- **`AiSetting#after_commit`** — re-runs `RubyLlmConfigurator.call` any time the settings row is saved, so changes made in the admin panel take effect immediately, without restarting the server.
- **`LocationDescriptionService`** (`app/services/location_description_service.rb`) — holds the Portuguese prompt template and calls `RubyLLM.chat(model:, provider:)` to generate the description text for a given place name.
- **`Admin::AiSettingsController`** (`app/controllers/admin/ai_settings_controller.rb`) — admin screen (`/admin/ai_settings/edit`) where the admin picks the active provider/model and enters each provider's API key. Leaving a key field blank on save keeps the previously stored key. The model field is backed by a `<datalist>` (populated from `RubyLLM.models.all`, see `AiSetting.models_for`) so the admin can only pick models RubyLLM actually knows about for the selected provider.
- **`Admin::PlacesController#generate_description`** (`app/controllers/admin/places_controller.rb`) — JSON endpoint (`POST /admin/places/generate_description`) used by the place form. Loads `AiSetting.current` and calls `LocationDescriptionService.call(name, setting.model, setting.provider)`.

## Admin flow

1. Admin opens **Configurações de IA** (`/admin/ai_settings/edit`), picks a provider, picks a model from the datalist, and pastes in the API key for that provider. Saving updates the single `AiSetting` row and immediately reconfigures `RubyLLM` (via the `after_commit` callback).
2. On the place form (new or edit), the admin types a place `name` and clicks **"Gerar com IA"**. A confirmation modal (plain ERB/CSS, no `confirm()`) shows the place name and asks to confirm.
3. Confirming calls the `generate-description` Stimulus controller (`app/javascript/controllers/generate_description_controller.js`), which `POST`s the name to `/admin/places/generate_description`.
4. The controller loads `AiSetting.current` and calls `LocationDescriptionService.call(name, model, provider)`, which builds the prompt and calls `RubyLLM.chat(model:, provider:)`.
5. On success, the generated text is written into the `content` textarea (the admin still has to save the form). On failure (missing/invalid key, unknown model, provider error, etc.) the endpoint returns a `422` with a JSON `error` message, and the exception is logged via `Rails.logger.error`.

## Supported providers

Defined in `AiSetting::PROVIDERS` / `AiSetting::PROVIDER_LABELS`:

- Anthropic
- OpenAI
- Gemini
- DeepSeek

Adding a new provider requires: a new encrypted API key column + migration, adding it to `AiSetting::PROVIDERS`/`PROVIDER_LABELS`, and adding its key to `RubyLlmConfigurator`.

## Troubleshooting

- **`RubyLLM::ConfigurationError: Missing configuration for <Provider>`** — the active provider in `AiSetting` has no API key saved for it. Add the key or switch to a provider that has one.
- **`RubyLLM::ModelNotFoundError: Unknown model ...`** — the stored `model` isn't a real model id for that provider. This shouldn't happen going forward since `AiSetting` validates `model` against `RubyLLM.models.all` on save, but pre-existing/manually-set records could still have a stale value.
