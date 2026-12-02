require "dotenv"
require "rspec"
require "deployagram/rspec"
require_relative "support/emailer_support"

Dotenv.load(File.expand_path("../.env", __dir__))

RSpec.configure do |config|
  config.include EmailerSupport

  # The Emailer runs in-process under rack-test, so no Proxy sees its calls. Deployagram starts the Collector, and the
  # test records each call itself.
  Deployagram::RSpec.install(config, proxy: false)
end
