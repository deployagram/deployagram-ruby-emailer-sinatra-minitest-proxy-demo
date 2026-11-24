# Emailer demo (Sinatra, Minitest)

A Sinatra application served by Puma, with Minitest service tests that call it over HTTP.

The application accepts `POST /Emailer/email`. It returns `204 No Content` for a valid email, `400 Bad Request` for a
malformed body, `405 Method Not Allowed` for any other method on that path, and `404 Not Found` for any other path.
It logs each valid email and sends nothing.

## Run the tests

```bash
bundle install
bundle exec rake test
```
