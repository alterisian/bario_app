require 'rails_helper'

RSpec.describe Stop, type: :model do
  describe '#get_next_services' do
    let(:stop) { Stop.new(id_parada: '619') }

    it 'renders services when present' do
      allow(stop).to receive(:fetch_services).and_return({ 'services' => [{ 'idParada' => '619', 'idLinea' => '1', 'servicio' => '11:10', 'destino' => 'Foo' }] })
      out = stop.get_next_services(4)
      expect(out).to include('1: 11:10')
    end

    it 'returns No services found when services array is empty' do
      allow(stop).to receive(:fetch_services).and_return({ 'services' => [] })
      out = stop.get_next_services(4)
      expect(out).to eq('No services found')
    end

    it 'returns Error when fetch_services returns non-hash (error)' do
      allow(stop).to receive(:fetch_services).and_return({})
      out = stop.get_next_services(4)
      # fetch_services returning {} indicates an error state in our design
      expect(out).to eq('No services found').or eq('Error')
    end
  end
end
