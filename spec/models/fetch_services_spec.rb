require 'rails_helper'

RSpec.describe Stop, type: :model do
  describe '#fetch_services' do
    let(:stop) { Stop.new(id_parada: '619') }

    before do
      allow(ApplicationController.helpers).to receive(:datetime_to_andalucia_format).and_return('31-12-2025+14:33')
    end

    it 'returns parsed JSON when response is 200 and normalizes servicios key' do
      url = stop.services_url(4)
      body = '{"servicios":[{"idParada":"619","idLinea":"4","servicio":"11:10","nombre":"M\u00e1laga-...","linea":"M-113","sentido":"1","destino":"Fuengirola","tipo":"1"}],"horaIni":"2026-01-01 11:10","horaFin":"2026-01-01 11:25"}'
      stub_request(:get, url).to_return(status: 200, body: body, headers: { 'Content-Type' => 'application/json' })

      result = stop.fetch_services(4)
      expect(result).to be_a(Hash)
      expect(result).to have_key('services')
      expect(result['services']).to be_an(Array)
    end

    it 'returns empty hash on non-200 response' do
      url = stop.services_url(4)
      stub_request(:get, url).to_return(status: 500, body: 'error')

      result = stop.fetch_services(4)
      expect(result).to eq({})
    end

    it 'handles timeouts gracefully' do
      url = stop.services_url(4)
      stub_request(:get, url).to_timeout

      result = stop.fetch_services(4)
      expect(result).to eq({})
    end

    it 'handles invalid JSON gracefully' do
      url = stop.services_url(4)
      stub_request(:get, url).to_return(status: 200, body: 'not json')

      result = stop.fetch_services(4)
      expect(result).to eq({})
    end
  end
end
