require "rack/test"
require "deployagram/inbound"
require_relative "../../lib/emailer/app"

# Shared by the Emailer service tests. The Emailer runs in-process under rack-test, so the test sends each request
# itself and records the call to the Collector, since no Proxy sees it.
module EmailerSupport
  include Rack::Test::Methods

  EMAILER_EMAIL_PATH = "/Emailer/email".freeze

  def app
    Emailer::App.new
  end

  # Sends a request from DontForget to the Emailer, records it and its response, and returns the response.
  def send_from_dont_forget(method, body: nil)
    logger = Deployagram::RSpec.suite.environment.logger_client
    headers = { "Accept" => "application/json" }
    headers["Content-Type"] = "application/json" if body
    Deployagram::Inbound.record_request(logger, caller: "ORG_ctm_01m33xaqvq0975h46w6bb18098:DontForget", callee: "Emailer", uri: EMAILER_EMAIL_PATH,
                                        method: method, headers: headers, body: body)

    env = { "HTTP_ACCEPT" => "application/json" }
    env["CONTENT_TYPE"] = "application/json" if body
    response = method == :post ? post(EMAILER_EMAIL_PATH, body, env) : get(EMAILER_EMAIL_PATH, {}, env)

    Deployagram::Inbound.record_response(logger, caller: "ORG_ctm_01m33xaqvq0975h46w6bb18098:DontForget", callee: "Emailer", response_code: response.status,
                                         headers: response.headers, body: response.body, method: method)
    response
  end
end
