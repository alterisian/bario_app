#!/usr/bin/env ruby
require_relative '../config/environment'
require 'vcr'
require 'webmock'

VCR.configure do |c|
  c.cassette_library_dir = File.join(Dir.pwd, 'spec', 'fixtures', 'vcr_cassettes')
  c.hook_into :webmock
  c.allow_http_connections_when_no_cassette = true
  c.default_cassette_options = { record: :all }
end

stop = Stop.find_or_initialize_by(id_parada: '619')
# Use the real helper to format the current datetime for the CTAN API
time_str = ApplicationController.helpers.datetime_to_andalucia_format
puts "Using horaIni=#{time_str} for the request"

puts "Recording cassette for stop id_parada=#{stop.id_parada}..."
VCR.use_cassette('ctan_services_619') do
  # temporarily allow real network while recording
  WebMock.allow_net_connect!
  begin
    result = stop.fetch_services(4)
    puts "Fetched: "; puts result.inspect
  ensure
    WebMock.disable_net_connect!(allow_localhost: true)
  end
end

path = File.join(Dir.pwd, 'spec', 'fixtures', 'vcr_cassettes', 'ctan_services_619.yml')
if File.exist?(path)
  puts "Cassette written to: #{path}\n---\n"
  puts File.read(path)
else
  STDERR.puts "Cassette not created: #{path}"
end
