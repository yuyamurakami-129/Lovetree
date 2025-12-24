source "https://rubygems.org"

ruby "3.2.2"

# ---- Rails 本体 & 必須 ----
gem "rails", "~> 7.1.5", ">= 7.1.5.2"
gem "pg", "~> 1.1"
gem "puma", ">= 5.0"
gem "sprockets-rails"
gem "importmap-rails"
gem "turbo-rails"
gem "stimulus-rails"
gem "tailwindcss-rails"
gem "jbuilder"
gem "bootsnap", require: false
gem "tzinfo-data", platforms: %i[windows jruby]

# ---- Devise ----
gem "devise", "~> 4.9"
gem "rails-i18n", "~> 7.0.0"   # ★ Devise の日本語化に必須

# ================================
# 開発 & テスト環境
# ================================
group :development, :test do
  gem "debug", platforms: %i[mri windows]

  # --- RSpec ---
  gem "rspec-rails"

  # --- FactoryBot / Faker ---
  gem "factory_bot_rails"
  gem "faker"

  # --- DBCleaner（system spec 用）---
  gem "database_cleaner-active_record"
end

# ================================
# 開発環境のみ
# ================================
group :development do
  gem "web-console"
end

# ================================
# テスト環境のみ
# ================================
group :test do
  gem "capybara"
  gem "selenium-webdriver"
end
