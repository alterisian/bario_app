require 'rails_helper'

RSpec.describe Stop, type: :model do
  describe '#get_next_services' do
    let(:stop) { Stop.new(id_parada: '619') }

    it 'renders services when present' do
    allow(stop).to receive(:fetch_services).and_return({'services' => [{'servicio' => '15:55', 'nombre' => 'M-110', 'linea' => 'M110', 'destino' => 'Flatotel'}]})
    result = stop.get_next_services
    expect(result).to be_an(Array)
    expect(result.first['servicio']).to eq('15:55')
    end

    it 'returns an empty array when services array is empty' do
      allow(stop).to receive(:fetch_services).and_return({'services' => []})
      expect(stop.get_next_services).to eq([])
    end

    it 'returns Error when fetch_services returns non-hash (error)' do
  allow(stop).to receive(:fetch_services).and_return({})
  out = stop.get_next_services(4)
  expect(out).to eq('Error')
    end
  end
end
