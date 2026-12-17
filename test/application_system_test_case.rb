require "test_helper"

# Capybara 3.40 resets Chrome sessions with Storage.clearDataForOrigin(origin: "*"), which
# Chrome 159+ rejects as an invalid URL. Fall back to clearing all browser cookies.
# Remove once Capybara ships a fix.
module ChromeResetCompat
  def execute_cdp(cmd, **params)
    super
  rescue Selenium::WebDriver::Error::InvalidArgumentError
    raise unless cmd == "Storage.clearDataForOrigin" && params[:origin] == "*"

    super("Network.clearBrowserCookies")
  end
end
Capybara::Selenium::Driver::ChromeDriver.prepend(ChromeResetCompat)

class ApplicationSystemTestCase < ActionDispatch::SystemTestCase
  driven_by :selenium, using: :headless_chrome, screen_size: [ 1400, 1400 ]
end
