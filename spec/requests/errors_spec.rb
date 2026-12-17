# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Errors' do
  describe 'GET /:code' do
    subject(:call) { get "/#{code}", headers: }

    let(:headers) { {} }

    context 'with an error code that has a description translation' do
      let(:code) { '400' }

      it 'responds with the code' do
        call
        expect(response).to have_http_status(:bad_request)
      end
    end

    context 'with an error code that does not have a description translation' do
      let(:code) { '405' }

      it 'responds with the code' do
        call
        expect(response).to have_http_status(:method_not_allowed)
      end
    end

    context 'with a non-html format' do
      let(:code) { '400' }
      let(:headers) { { 'ACCEPT' => 'application/json' } }

      it 'responds with the code' do
        call
        expect(response).to have_http_status(:bad_request)
      end
    end
  end
end
