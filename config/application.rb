require_relative "boot"

require "rails/all"

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module Hamers
  class Application < Rails::Application
    config.load_defaults 8.1

    # Compatibility with data written before the Rails 8.1 upgrade (the app previously
    # ran without load_defaults). Changing these would invalidate existing data:
    #
    # - Signed global IDs in Action Text bodies, signed blob IDs, sessions and cookies
    #   are all derived from the key generator. SHA256 would break every existing one.
    config.active_support.key_generator_hash_digest_class = OpenSSL::Digest::SHA1
    # - devise-two-factor stores otp_secret with Active Record encryption, keyed with SHA1.
    config.active_record.encryption.hash_digest_class = OpenSSL::Digest::SHA1
    # - Several associations (e.g. Event#usergroup) are optional in practice.
    config.active_record.belongs_to_required_by_default = false

    config.autoload_lib(ignore: %w[assets tasks])

    config.time_zone = "Amsterdam"
    config.i18n.default_locale = :nl

    config.to_prepare do
      Doorkeeper::ApplicationsController.layout "application"
      Doorkeeper::AuthorizationsController.layout "application"
      Doorkeeper::AuthorizedApplicationsController.layout "application"

      Devise::SessionsController.layout "application_public"
      Devise::InvitationsController.layout "application_public"
      Devise::RegistrationsController.layout "application_public"
      Devise::ConfirmationsController.layout "application_public"
      Devise::UnlocksController.layout "application_public"
      Devise::PasswordsController.layout "application_public"
    end

    Diffy::Diff.default_format = :html
  end
end
