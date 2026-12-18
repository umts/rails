# frozen_string_literal: true

ENV['RAILS_ENV'] ||= 'test'
require_relative 'dummy/config/environment'

require 'rspec/rails'
require 'umts/rails/rspec'

RSpec.configure do |config|
  config.filter_rails_from_backtrace!
  config.infer_spec_type_from_file_location!
  config.use_transactional_fixtures = true
  config.include FactoryBot::Syntax::Methods
  config.before :each, type: :system do
    driven_by :rack_test
  end
end

UMTS::Rails::RSpec.use_auth_helper!
