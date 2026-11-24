module Emailer
  # Sinatra drops Content-Type from 204 responses, as RFC 9110 allows. The Emailer's contract, shared with the Java
  # and Node demos, keeps it, so this middleware restores it on the way out.
  class KeepJsonContentType
    def initialize(app)
      @app = app
    end

    def call(env)
      status, headers, body = @app.call(env)
      if status == 204 && env["PATH_INFO"] == App::EMAIL_PATH
        headers["content-type"] = App::JSON_TYPE
      end
      [status, headers, body]
    end
  end
end
