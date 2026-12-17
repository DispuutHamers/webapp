source "https://rubygems.org"

ruby file: ".ruby-version"

gem "rails", "~> 8.1.0"

# Asset pipeline, JavaScript and CSS (no Node required)
gem "importmap-rails"
gem "propshaft"
gem "stimulus-rails"
gem "tailwindcss-rails"
gem "turbo-rails"
gem "lexxy"

# Server and database
gem "puma"
gem "sqlite3"
gem "bootsnap", require: false

# Authentication and authorization
gem "devise"
gem "devise_invitable", "~> 2.0" # 3.x moves invitations to a new table and changes the invite flow
gem "devise-two-factor"
gem "doorkeeper"
gem "doorkeeper-i18n"

# Models
gem "active_storage_validations"
gem "gutentag"
gem "image_processing"
gem "ruby-vips", require: false # loaded by image_processing when variants are made; image_processing 2 no longer depends on it
gem "lockbox"
gem "paper_trail"
gem "paranoia"
gem "ransack"

# Views and helpers
gem "diffy"
gem "icalendar"
gem "loaf"
gem "pagy"
gem "rails-i18n"
gem "rails_heroicons"
gem "rqrcode"

# Integrations and operations
gem "google-apis-drive_v3"
gem "kamal", require: false
gem "tzinfo-data", platforms: %i[windows jruby]

group :production do
  gem "honeybadger"
  gem "whenever", require: false
end

group :development, :test do
  gem "brakeman", require: false
  gem "bundler-audit", require: false
  gem "rubocop-rails-omakase", require: false
end

group :development do
  gem "any_login"
  gem "bullet"
  gem "memory_profiler", require: false
  gem "rack-mini-profiler"
  gem "stackprof"
  gem "web-console"
end

group :test do
  gem "capybara"
  gem "rails-controller-testing"
  gem "selenium-webdriver"
  gem "shoulda-context"
end
