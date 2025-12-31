require 'rails_helper'

RSpec.describe ApplicationHelper, type: :helper do
  describe '#api_time' do
    it 'returns an ISO8601 UTC timestamp' do
      t = helper.api_time
      expect(t).to be_a(String)
      # ISO8601 like 2025-12-31T12:34:56Z
      expect(t).to match(/\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}Z/)
    end
  end
end
