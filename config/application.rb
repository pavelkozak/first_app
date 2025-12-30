require_relative "boot"

require "rails"
require "active_model/railtie"
require "active_job/railtie"
require "active_record/railtie"
require "action_controller/railtie"
require "action_mailer/railtie"
require "action_view/railtie"

Bundler.require(*Rails.groups)

module FirstApp
  class Application < Rails::Application
    config.load_defaults 7.0
    config.api_only = true

    # Configure error handling middleware
    config.exceptions_app = ->(env) {
      ErrorsController.action(:show).call(env)
    }
  end
end
