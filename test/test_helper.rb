ENV["RAILS_ENV"] ||= "test"
require File.expand_path('../../config/environment', __FILE__)
require 'rails/test_help'
require 'capybara'

# shoulda-context 2.0 patches Rails::TestUnitReporter#format_rerun_snippet with code that calls
# an instance-level `executable`, which Rails 8.1 no longer has. Remove once shoulda-context is fixed.
Rails::TestUnitReporter.define_method(:executable) { self.class.executable }

class ActionController::TestCase
  include Devise::Test::ControllerHelpers
end

class ActiveSupport::TestCase
  include Devise::Test::IntegrationHelpers

  ActiveRecord::Migration.check_all_pending!

  # Setup all fixtures in test/fixtures/*.yml for all tests in alphabetical order.
  #
  # Note: You'll currently still have to declare fixtures explicitly in integration tests
  # -- they do not yet inherit this setting
  fixtures :all

  # Allow manually enable versioning for specific tests
  def with_versioning
    was_enabled = PaperTrail.enabled?
    was_enabled_for_request = PaperTrail.request.enabled?
    PaperTrail.enabled = true
    PaperTrail.request.enabled = true
    begin
      yield
    ensure
      PaperTrail.enabled = was_enabled
      PaperTrail.request.enabled = was_enabled_for_request
    end
  end
end
