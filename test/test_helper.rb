require "minitest/autorun"
require "net/http"
require "uri"
require "dotenv"
require "deployagram/minitest"
require_relative "../lib/emailer/server"

Dotenv.load(File.expand_path("../.env", __dir__))

# The Proxy settings that route DontForget -> Emailer through the Proxy. The caller is namespaced, as AGENTS.md asks.
# The Node Emailer demos use EmailClient.
EMAILER_EMAIL_PATH = "/Emailer/email".freeze
APP_URL_FOR_PROXY = "http://host.docker.internal:#{Emailer::Server::APP_PORT}".freeze
PROXY_CONFIG = {
  "proxy.namesOfSourceApps.Emailer/email" => "ORG_ctm_01m33xaqvq0975h46w6bb18098:DontForget",
  "proxy.proxiedAppNames.Emailer/email" => "Emailer",
  "proxy.proxiedApps.Emailer/email" => "#{APP_URL_FOR_PROXY}#{EMAILER_EMAIL_PATH}",
}.freeze

# The Emailer runs in this process, as the application under test. It starts once, before the first test.
EMAILER = Emailer::Server.new.start
Minitest.after_run { EMAILER.stop }

Deployagram::Minitest.install(proxy_config: PROXY_CONFIG)

class DeployagramTest < Minitest::Test
  # Sends a request through the Proxy, which forwards it to the Emailer and records the exchange.
  def send_through_proxy(method, body: nil, content_type: "application/json")
    uri = URI(Deployagram::Minitest.environment.proxy.url + EMAILER_EMAIL_PATH)
    request = Net::HTTP.const_get(method.to_s.capitalize).new(uri)
    request["Accept"] = "application/json"
    if body
      request["Content-Type"] = content_type
      request.body = body
    end
    Net::HTTP.start(uri.host, uri.port) { |http| http.request(request) }
  end
end
