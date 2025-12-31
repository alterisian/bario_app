require 'rails_helper'

RSpec.describe ApplicationHelper, type: :helper do
  include ActiveSupport::Testing::TimeHelpers
  describe '#datetime_to_andalucia_format' do
    it 'formats DateTime.now to dd-mm-YYYY+HH:MM' do
      travel_to Time.new(2025, 12, 31, 12, 23, 19) do
        expect(helper.datetime_to_andalucia_format).to eq('31-12-2025+12:23')
      end
    end
  end
end
