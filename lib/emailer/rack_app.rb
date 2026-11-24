require_relative "app"
require_relative "keep_json_content_type"

module Emailer
  # The Emailer as a Rack application: the Sinatra app, wrapped by the header middleware.
  RACK_APP = KeepJsonContentType.new(App)
end
