require 'rails_helper'

RSpec.describe StopsHelper, type: :helper do
  describe '#output_current_time' do
    it 'returns a human readable time like "31 Dec, 2025 17:07:54"' do
      value = helper.output_current_time
      expect(value).to be_a(String)
      # Expect a space between date and time
      expect(value).to match(/\d{2} \w{3}, \d{4} \d{2}:\d{2}:\d{2}/)
    end
  end
end
