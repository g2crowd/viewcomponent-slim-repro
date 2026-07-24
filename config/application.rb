require_relative 'boot'

require 'action_controller/railtie'
require 'action_view/railtie'

module ViewComponentSlimRepro
  class Application < Rails::Application
    config.eager_load = false
    config.secret_key_base = 'viewcomponent-slim-repro-test-secret-key-base-not-used-in-production'
    config.consider_all_requests_local = true
  end
end
