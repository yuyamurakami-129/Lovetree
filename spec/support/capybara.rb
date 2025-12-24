require 'capybara/rspec'
require 'selenium/webdriver'

Capybara.default_max_wait_time = 5

Capybara.register_driver :chrome_headless do |app|
  Capybara::Selenium::Driver.new(app,
    browser: :chrome,
    options: Selenium::WebDriver::Chrome::Options.new(args: %w[headless disable-gpu no-sandbox window-size=1400,1400])
  )
end

Capybara.javascript_driver = :chrome_headless
