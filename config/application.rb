# frozen_string_literal: true

require_relative "boot"

require "rails"
require "active_support/railtie"

Bundler.require(*Rails.groups)

module StringCalculatorApp
  class Application < Rails::Application
    config.load_defaults 7.1
    config.eager_load = false
  end
end