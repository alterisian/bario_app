require 'rails_helper'

RSpec.describe 'CTAN services integration', :vcr do
  it 'records and returns a services response' do
    stop = Stop.find_or_initialize_by(id_parada: '619')

    # Freeze the formatted time so the recorded cassette uses a stable URL
    allow(ApplicationController.helpers).to receive(:datetime_to_andalucia_format).and_return('09-11-2015+11:10')

    VCR.use_cassette('ctan_services_619') do
      # Allow real HTTP for the duration of this recording
      WebMock.allow_net_connect!
      begin
        result = stop.fetch_services(4)
      ensure
        # Re-disable real HTTP after recording to keep tests hermetic
        WebMock.disable_net_connect!(allow_localhost: true)
      end

      expect(result).to be_a(Hash)
      expect(result).to have_key('services')
    end
  end
end
