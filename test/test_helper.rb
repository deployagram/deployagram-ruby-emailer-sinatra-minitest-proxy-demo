require "minitest/autorun"
require "net/http"
require "uri"
require_relative "../lib/emailer/server"

EMAILER_EMAIL_PATH = "/Emailer/email".freeze

# The Emailer runs in this process, as the application under test. It starts once, before the first test.
EMAILER = Emailer::Server.new.start
Minitest.after_run { EMAILER.stop }

class EmailerTest < Minitest::Test
  # Sends a request straight to the Emailer, and returns the response.
  def send_request(method, body: nil, content_type: "application/json", path: EMAILER_EMAIL_PATH)
    uri = URI("http://localhost:#{Emailer::Server::APP_PORT}#{path}")
    request = Net::HTTP.const_get(method.to_s.capitalize).new(uri)
    request["Accept"] = "application/json"
    if body
      request["Content-Type"] = content_type
      request.body = body
    end
    Net::HTTP.start(uri.host, uri.port) { |http| http.request(request) }
  end
end
