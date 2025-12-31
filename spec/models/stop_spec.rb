require 'rails_helper'

RSpec.describe Stop, type: :model do
  describe '#services_url' do
    it 'builds the ctan api url with formatted time' do
      stop = Stop.new(id_parada: '55')
      allow(ApplicationController.helpers).to receive(:datetime_to_andalucia_format).and_return('09-11-2015+11:10')

      expect(stop.services_url(4)).to eq('http://api.ctan.es/v1/Consorcios/4/paradas/55/servicios?horaIni=09-11-2015+11:10')
    end
  end

  describe '#fetch_services' do
    it 'calls the ctan api and returns parsed JSON' do
      stop = Stop.new(id_parada: '55')
      # stub the formatted time
      allow(ApplicationController.helpers).to receive(:datetime_to_andalucia_format).and_return('09-11-2015+11:10')

      # expected url
      url = 'http://api.ctan.es/v1/Consorcios/4/paradas/55/servicios?horaIni=09-11-2015+11:10'

      # stub the HTTP request (spec currently expects method to be implemented)
      stub_request(:get, url).to_return(status: 200, body: '{"services": []}', headers: { 'Content-Type' => 'application/json' })

      # call the method and expect parsed JSON (this will fail until implemented)
      result = stop.fetch_services(4)
      expect(result).to be_a(Hash)
      expect(result['services']).to eq([])
    end
  end
end
