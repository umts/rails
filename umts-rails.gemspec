# frozen_string_literal: true

require_relative 'lib/umts/rails/version'

Gem::Specification.new do |spec|
  spec.name = 'umts-rails'
  spec.version = UMTS::Rails::VERSION
  spec.authors = ['UMTS']
  spec.email = ['transportation-it@admin.umass.edu']
  spec.homepage = 'https://github.com/umts/rails'
  spec.summary = 'Common UMTS Rails components.'
  spec.license = 'MIT'

  spec.metadata['source_code_uri'] = spec.homepage
  spec.metadata['changelog_uri'] = "#{spec.homepage}/releases"
  spec.metadata['rubygems_mfa_required'] = 'true'

  spec.files = Dir.chdir(File.expand_path(__dir__)) do
    Dir['{app,config,db,lib}/**/*', 'LICENSE.md', 'README.md']
  end

  spec.add_dependency 'action_policy', '>= 0.7.8'
  spec.add_dependency 'capybara', '>= 3.40.0'
  spec.add_dependency 'factory_bot_rails', '>= 6.5.1'
  spec.add_dependency 'faker', '>= 3.8.0'
  spec.add_dependency 'haml_lint', '>= 0.78.0'
  spec.add_dependency 'haml-rails', '>= 3.1.0'
  spec.add_dependency 'kaminari', '>= 1.3.3'
  spec.add_dependency 'omniauth', '>= 2.4.3'
  spec.add_dependency 'omniauth-entra-id', '>= 3.1.1'
  spec.add_dependency 'omniauth-rails_csrf_protection', '>= 2.0.1'
  spec.add_dependency 'paper_trail', '>= 17.0.0'
  spec.add_dependency 'rails', '>= 8.1.0', '< 8.2.0'
  spec.add_dependency 'rspec-rails', '>= 8.1.0'
  spec.add_dependency 'rubocop-capybara', '>= 3.1.0'
  spec.add_dependency 'rubocop-factory_bot', '>= 2.28.0'
  spec.add_dependency 'rubocop-performance', '>= 1.27.0'
  spec.add_dependency 'rubocop-rails', '>= 2.38.0'
  spec.add_dependency 'rubocop-rake', '>= 0.7.1'
  spec.add_dependency 'rubocop-rspec', '>= 3.11.0'
  spec.add_dependency 'rubocop-rspec_rails', '>= 2.33.0'
  spec.add_dependency 'selenium-webdriver', '>= 4.55.0'
  spec.add_dependency 'shoulda-matchers', '>= 8.0.1'
  spec.add_dependency 'simplecov', '>= 1.3.2'
  spec.required_ruby_version = '>= 3.3.0'
end
