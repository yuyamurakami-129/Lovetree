require_relative "boot"

require "rails/all"

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module LoveTreeApp
  class Application < Rails::Application
    # Initialize configuration defaults for originally generated Rails version.
    config.load_defaults 7.1

    # form_with の remote: true をデフォルトにしない
    config.action_view.form_with_generates_remote_forms = true

    # --- 日本語化設定（追加） ---
    config.i18n.default_locale = :ja
    config.i18n.available_locales = [:ja, :en]
    config.i18n.load_path += Dir[Rails.root.join("config/locales/**/*.{rb,yml}").to_s]

    # lib 配下の autoload 設定
    config.autoload_lib(ignore: %w(assets tasks))

    # TimeZone 変更したい場合はここで設定
    # config.time_zone = "Tokyo"
  end
end

