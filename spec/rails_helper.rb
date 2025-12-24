# This file is copied to spec/ when you run 'rails generate rspec:install'
require 'spec_helper'
ENV['RAILS_ENV'] ||= 'test'
require_relative '../config/environment'

abort("The Rails environment is running in production mode!") if Rails.env.production?

require 'rspec/rails'

# --- spec/support 以下を自動読み込みする設定 ---
Dir[Rails.root.join("spec/support/**/*.rb")].sort.each { |f| require f }

begin
  ActiveRecord::Migration.maintain_test_schema!
rescue ActiveRecord::PendingMigrationError => e
  abort e.to_s.strip
end

RSpec.configure do |config|
  # --- Fixtures ---
  config.fixture_paths = [Rails.root.join('spec/fixtures')]

  # --- トランザクションを使ったテスト ---
  config.use_transactional_fixtures = false

  # --- spec の種類をディレクトリ構造から推測 ---
  config.infer_spec_type_from_file_location!

  # --- Rails のバックトレースを見やすく ---
  config.filter_rails_from_backtrace!

  # --- FactoryBot を毎回 include する ---
  config.include FactoryBot::Syntax::Methods

  # --- Devise の test helper（system spec 用）---
  config.include Devise::Test::IntegrationHelpers, type: :system

  # --- system spec を headless chrome で動かす設定 ---
  config.before(:each, type: :system) do
    driven_by :chrome_headless
  end
end
