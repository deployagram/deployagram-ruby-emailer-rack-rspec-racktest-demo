require "rack/test"
require_relative "../../lib/emailer/app"

# Shared by the Emailer service tests. The Emailer runs in-process under rack-test, so each test sends its requests
# directly to the application.
module EmailerSupport
  include Rack::Test::Methods

  EMAILER_EMAIL_PATH = "/Emailer/email".freeze

  def app
    Emailer::App.new
  end

  # Sends a request to the Emailer, and returns the response.
  def send_to_emailer(method, body: nil)
    env = { "HTTP_ACCEPT" => "application/json" }
    env["CONTENT_TYPE"] = "application/json" if body
    method == :post ? post(EMAILER_EMAIL_PATH, body, env) : get(EMAILER_EMAIL_PATH, {}, env)
  end
end
