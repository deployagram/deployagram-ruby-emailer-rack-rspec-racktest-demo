require "dotenv"
require "rspec"
require_relative "support/emailer_support"

Dotenv.load(File.expand_path("../.env", __dir__))

RSpec.configure do |config|
  config.include EmailerSupport
end
