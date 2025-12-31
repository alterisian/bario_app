require 'vcr'

VCR.configure do |c|
  c.cassette_library_dir = File.join(Dir.pwd, 'spec', 'fixtures', 'vcr_cassettes')
  c.hook_into :webmock
  c.configure_rspec_metadata!
  # do not record new episodes unless explicitly allowed
  c.default_cassette_options = { record: :once }
  # Allow real HTTP connections when recording new cassettes
  c.allow_http_connections_when_no_cassette = true
  # Ensure WebMock permits real connections during cassette recording
  WebMock.allow_net_connect!
end
