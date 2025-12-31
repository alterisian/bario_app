require 'rails_helper'

RSpec.describe ApplicationController, type: :controller do
  controller do
    def index
      render plain: 'ok'
    end
  end

  it 'responds successfully to anonymous controller action' do
    routes.draw { get 'index' => 'anonymous#index' }
    get :index
    expect(response).to have_http_status(:ok)
    expect(response.body).to eq('ok')
  end
end
