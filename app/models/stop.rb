class Stop < ApplicationRecord
	# Build the Andalucia API URL for services at this stop.
	# region - numeric region/consorcio id (default 4 for Malaga)
	def services_url(region = 4)
		time_str = ApplicationController.helpers.datetime_to_andalucia_format
		"http://api.ctan.es/v1/Consorcios/#{region}/paradas/#{id_parada}/servicios?horaIni=#{time_str}"
	end

	# Fetch upcoming services from Andalucia (CTAN) API for this stop.
	# Outline / stub: implementation will perform HTTP GET and parse JSON.
	# Returns parsed JSON (Hash) on success.
	def fetch_services(region = 4)
		url = services_url(region)

		begin
			require 'faraday' unless defined?(::Faraday)
		rescue LoadError => e
			Rails.logger.error("Stop#fetch_services: Faraday not available: #{e.message}")
			return {}
		end

		conn = ::Faraday.new(url: url) do |f|
			f.request :url_encoded
			f.adapter ::Faraday.default_adapter
		end

		response = nil
		begin
			response = conn.get
			if response.status == 200
				# Parse JSON body and return as Hash
				parsed = JSON.parse(response.body)
				# Normalize known Spanish keys to English equivalents for downstream code/tests
				if parsed.key?('servicios') && !parsed.key?('services')
					parsed['services'] = parsed.delete('servicios')
				end
				return parsed
			else
				Rails.logger.warn("Stop#fetch_services: non-200 response=#{response.status} for url=#{url}")
				return {}
			end
		rescue ::Faraday::TimeoutError, ::Faraday::ConnectionFailed => e
			Rails.logger.error("Stop#fetch_services: network error: #{e.class} #{e.message}")
			return {}
		rescue JSON::ParserError => e
			Rails.logger.error("Stop#fetch_services: JSON parse error: #{e.message}")
			return {}
		end
	end

	# Return an Array of upcoming service Hashes for use in views.
	# - On success: returns an Array (possibly empty) of service Hashes
	# - If the API call failed or returned an unexpected shape: returns the string 'Error'
	def get_next_services(region = 4)
		data = fetch_services(region)

		# If fetch_services returned something other than a Hash, signal an error
		return 'Error' unless data.is_a?(Hash)

		# If the response is a Hash but doesn't include a 'services' key, treat as an error
		return 'Error' unless data.key?('services')

		services = data['services'] || []

		# Always return an Array for successful responses (empty array means no upcoming services)
		services
	end
end
