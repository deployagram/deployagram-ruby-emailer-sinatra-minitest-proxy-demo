# Deployagram Ruby Emailer demo (Sinatra, Minitest, HTTP Proxy)

The Emailer again, as a Sinatra app served by Puma, with the service tests in Minitest. The tests call the application
through the Deployagram HTTP Proxy, which records the traffic for the Collector. Compare the Rack and RSpec version in
`DEMOS/ruby/deployagram-ruby-emailer-rack-rspec-proxy-demo`: same behaviour, same Proxy settings, different framework and
runner.

Sinatra drops `Content-Type` from 204 responses. `lib/emailer/keep_json_content_type.rb` restores it, because the
Emailer's contract, shared with the Java and Node demos, keeps the header.

## Run

```bash
bundle install
bundle exec ruby -Itest -e 'Dir["test/*_test.rb"].each { |f| require "./#{f}" }'
```

Docker must be running, with `.env` and `.deployagram` in this folder (copied from the Node demo; both are kept out of git).

## Status

- [x] `bundle exec` runs 3 of 3 tests through the Proxy. The Collector records each call under the test's marker.
- [ ] Pipeline.

## License Files

You will need to obtain a license to be able to use Deployagram. This can be done through the deployagram.com site.
