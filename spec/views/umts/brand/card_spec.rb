# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'umts/_card.html.haml' do
  before do
    render layout: 'umts/card' do |card|
      card.heading heading
      card.nav_items { nav_items }
      card.body { body }
    end
  end

  context 'without nav items' do
    let(:heading) { 'Bare heading' }
    let(:nav_items) { nil }
    let(:body) { 'Bare content' }

    it 'renders successfully with the given content' do
      expect(rendered).to have_text('Bare heading').and(have_text('Bare content'))
    end
  end

  context 'with nav items' do
    let(:heading) { 'Nav heading' }
    let(:nav_items) { <<~NAV_ITEMS.html_safe }
      <li class="nav-item">
        <a href="#">Nav link</a>
      </li>
    NAV_ITEMS
    let(:body) { 'Nav content' }

    it 'renders successfully with the given content' do
      expect(rendered).to have_text('Nav heading').and(have_link('Nav link')).and(have_text('Nav content'))
    end
  end
end
