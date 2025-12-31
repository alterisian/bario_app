module ApplicationHelper
	# Return current time in ISO8601 UTC format suitable for APIs: 2025-12-31T12:34:56Z
	def api_time(time = Time.now)
		time.utc.iso8601
	end

	# Format DateTime/Time for the Andalucia API: dd-mm-YYYY+HH:MM
	def datetime_to_andalucia_format(time = Time.now)
		time.strftime('%d-%m-%Y+%H:%M')
	end
end
