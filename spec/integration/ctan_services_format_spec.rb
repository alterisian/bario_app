require 'rails_helper'

RSpec.describe 'CTAN services format for stop 619', :vcr do
  it 'matches expected structure and keys' do
    stop = Stop.find_or_initialize_by(id_parada: '619')

    # Use the recorded cassette
    # Stub the helper to the recorded datetime so VCR will match the request URI
    allow(ApplicationController.helpers).to receive(:datetime_to_andalucia_format).and_return('31-12-2025+14:33')

    VCR.use_cassette('ctan_services_619') do
      result = stop.fetch_services(4)

      expect(result).to be_a(Hash)
      expect(result).to have_key('services')
      expect(result['services']).to be_an(Array)

      # Check at least one service has expected keys
      service = result['services'].first
      expect(service).to include('idParada', 'idLinea', 'servicio', 'nombre', 'linea', 'sentido', 'destino', 'tipo')

      # horaIni/horaFin should match YYYY-MM-DD HH:MM
      expect(result).to have_key('horaIni')
      expect(result).to have_key('horaFin')
      datetime_regex = /\d{4}-\d{2}-\d{2} \d{2}:\d{2}/
      expect(result['horaIni']).to match(datetime_regex)
      expect(result['horaFin']).to match(datetime_regex)
    end
  end
end
