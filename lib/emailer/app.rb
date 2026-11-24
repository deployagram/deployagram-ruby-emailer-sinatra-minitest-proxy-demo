require "sinatra/base"
require_relative "email"

module Emailer
  # The Emailer as a Sinatra application. It serves POST /Emailer/email:
  # 204 for a valid email, 400 for a malformed body, and 405 for any other method on that path.
  # Any other path is a 404. It logs each valid email and does not send anything.
  class App < Sinatra::Base
    EMAIL_PATH = "/Emailer/email".freeze
    JSON_TYPE = "application/json".freeze

    set :show_exceptions, false
    set :raise_errors, false

    before do
      content_type JSON_TYPE if request.path_info == EMAIL_PATH
    end

    post EMAIL_PATH do
      email = EmailParser.parse(request.body.read)
      log_receipt(email)
      status 204
      body nil
    rescue MalformedEmailError => e
      warn "Rejected malformed email request: #{e.message}"
      halt 400
    end

    %i[get put patch delete head options].each do |verb|
      send(verb, EMAIL_PATH) { halt 405 }
    end

    not_found do
      ""
    end

    private

    # Missing fields are logged as "null", as the Java and Node Emailers do.
    def log_receipt(email)
      puts %(Received email for #{show(email.email)} with subject "#{show(email.subject)}": #{show(email.body)})
    end

    def show(value)
      value.nil? ? "null" : value
    end
  end
end
