# frozen_string_literal: true

require_relative 'rails/auth'
require_relative 'rails/collector'
require_relative 'rails/core_ext'
require_relative 'rails/current'
require_relative 'rails/engine'
require_relative 'rails/errors'
require_relative 'rails/policy'
require_relative 'rails/sessions_controller'
require_relative 'rails/version'

module UMTS
  module Rails
    mattr_reader :using_dynamic_error_pages, :using_university_trademarks, :using_oauth, instance_accessor: false
    mattr_accessor :development_login_users, default: -> { { 'Users' => User.all } }, # simplecov:disable method
                                             instance_accessor: false

    class << self
      def entra_tenant_id = '7bd08b0b-3395-4dc1-94bb-d0b2e56a497f'

      def protect_university_trademarks!
        return if using_university_trademarks

        raise 'Not opted in to university trademarks'
      end

      def use_dynamic_error_pages!
        ::Rails.application.config.exceptions_app = ::Rails.application.routes
        @@using_dynamic_error_pages = true # rubocop:disable Style/ClassVars
      end

      def use_oauth! # rubocop:disable Metrics
        require 'omniauth'
        require 'omniauth-entra-id'
        require 'omniauth/rails_csrf_protection'

        entra_id = entra_credentials

        ::OmniAuth.config.logger = ::Rails.logger
        ::OmniAuth.config.request_validation_phase = ::OmniAuth::AuthenticityTokenProtection.new(key: :_csrf_token)
        ::Rails.application.config.middleware.use ::OmniAuth::Builder do
          provider :entra_id, entra_id
          if ::Rails.env.development? # simplecov:disable branch
            # simplecov:disable
            provider :developer, fields: %i[uid email first_name last_name], uid_field: :uid
            # simplecov:enable
          end
        end
        @@using_oauth = true # rubocop:disable Style/ClassVars
      end

      def use_university_trademarks!
        ::Rails.application.config.assets.paths += [trademark_root]
        ::Rails.application.config.assets.precompile += trademark_paths
        @@using_university_trademarks = true # rubocop:disable Style/ClassVars
      end

      private

      # TODO: Replace usages with creds api once on rails 8.2.
      def creds(*keys)
        ::ENV.fetch(keys.join('__').upcase) do
          ::Rails.application.credentials.dig(*keys) # simplecov:disable
        end
      end

      def entra_credentials
        { tenant_id: entra_tenant_id,
          client_id: creds(:entra_id, :client_id),
          client_secret: creds(:entra_id, :client_secret) }
      end

      def trademark_root = ::UMTS::Rails::Engine.root.join('app/trademarks/')

      def trademark_paths = ::Dir.glob(trademark_root.join('**/*')).reject { |path| ::File.directory?(path) }
    end
  end
end
