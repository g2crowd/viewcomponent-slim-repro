require 'rails_helper'

RSpec.describe NullComponent, type: :component do
  it 'renders the component' do
    render_inline(described_class.new)
    expect(page.text).to include('null')
  end
end
