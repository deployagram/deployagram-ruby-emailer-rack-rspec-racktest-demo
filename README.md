# Emailer demo (Rack, RSpec, rack-test)

The Emailer as a Rack application, with RSpec service tests that call it in-process with rack-test. There is no server
and no Proxy: the test sends each request itself, and records the call to the Deployagram Collector with
`Deployagram::Inbound.record_request` and `record_response`.

## Limits of rack-test

The Emailer's contract also sends `Content-Type: application/json` with its `204`. Rack 3 does not allow that header on a
`204`, and rack-test's response does not keep it, so this demo does not check it. The Puma-based Emailer demos check it
over HTTP.

## Run the tests

Docker must be running. `.env` holds the Deployagram licence key and cloud credentials, and `.deployagram` holds the
licence file. Both are kept out of git.

```bash
bundle install
bundle exec rspec
```

## License Files

You will need to obtain a license to be able to use Deployagram. This can be done through the deployagram.com site.
