require 'rails_helper'

RSpec.describe SearchController, type: :controller do
  render_views

  describe 'GET #index' do
    it 'responds with rendered HTML' do
      get :index
      # BUG: response.body is "" when this spec runs after null_component_spec.rb
      expect(response.body).to include('search results')
    end
  end
end
