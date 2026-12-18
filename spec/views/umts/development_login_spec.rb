# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'umts/development_login.html.haml' do
  subject(:call) { render template: 'umts/development_login' }

  let(:user) { Struct.new(:entra_uid, :name).new('test-uid', 'Bobo Test') }

  before { allow(UMTS::Rails).to receive(:development_login_users).and_return(-> { { 'Users' => [user] } }) }

  it 'renders successfully' do
    call
    expect(rendered).to be_present
  end
end
