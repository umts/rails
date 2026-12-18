# frozen_string_literal: true

require_relative 'rspec/auth_helper'

# simplecov:disable
module UMTS
  module Rails
    module RSpec
      class << self
        def use_spec_helper! # rubocop:disable Metrics
          require 'simplecov'

          ::SimpleCov.start 'rails' do
            cover_views
            track_tests
            enable_coverage :branch, :method
            minimum_coverage line: 100, branch: 100, method: 100
            # TODO: Remove when/if jbuilder removes its implicit uncovered branch.
            skip(/.*\.jbuilder$/)
          end

          ::RSpec.configure do |config|
            config.expect_with :rspec do |expectations|
              expectations.include_chain_clauses_in_custom_matcher_descriptions = true
            end
            config.mock_with :rspec do |mocks|
              mocks.verify_partial_doubles = true
            end
            config.shared_context_metadata_behavior = :apply_to_host_groups
            config.filter_run_when_matching :focus
            config.example_status_persistence_file_path = 'spec/examples.txt'
            config.disable_monkey_patching!
            config.default_formatter = 'doc' if config.files_to_run.one?
            config.profile_examples = 10
            config.order = :random
            ::Kernel.srand config.seed
          end
        end

        def use_rails_helper! # rubocop:disable Metrics
          # rubocop:disable-next Rails/Exit
          abort('The Rails environment is running in production mode!') if ::Rails.env.production?

          require 'capybara'
          require 'factory_bot_rails'
          require 'faker'
          require 'rspec/rails'
          require 'selenium-webdriver'
          require 'shoulda-matchers'

          ::Rails.root.glob('spec/support/**/*.rb').sort_by(&:to_s).each { |f| require f }

          begin
            ::ActiveRecord::Migration.maintain_test_schema!
          rescue ::ActiveRecord::PendingMigrationError => e
            abort e.to_s.strip # rubocop:disable Rails/Exit
          end

          ::RSpec.configure do |config|
            config.fixture_paths = [::Rails.root.join('spec/fixtures')]
            config.use_transactional_fixtures = true
            config.infer_spec_type_from_file_location!
            config.filter_rails_from_backtrace!

            config.include ::ActiveSupport::Testing::TimeHelpers
            config.include ::FactoryBot::Syntax::Methods

            config.before do
              Faker::UniqueGenerator.clear
            end

            config.before :each, type: :system do
              driven_by :rack_test
            end

            config.before :each, :js, type: :system do
              driven_by :selenium, using: :headless_chrome
            end
          end

          ::Shoulda::Matchers.configure do |config|
            config.integrate do |with|
              with.test_framework :rspec
              with.library :rails
            end
          end
        end

        def use_auth_helper!
          ::OmniAuth.config.test_mode = true
          ::RSpec.configuration.include ::UMTS::Rails::RSpec::AuthHelper
        end
      end
    end
  end
end
# simplecov:enable
