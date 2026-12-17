# frozen_string_literal: true

require_relative 'rails/collector'
require_relative 'rails/core_ext'
require_relative 'rails/engine'
require_relative 'rails/errors_controller'
require_relative 'rails/version'

module UMTS
  module Rails
    class << self
      attr_reader :using_university_trademarks, :using_dynamic_error_pages

      def use_university_trademarks!
        ::Rails.application.config.assets.paths += [trademark_root]
        ::Rails.application.config.assets.precompile += trademark_paths
        @using_university_trademarks = true
      end

      def use_dynamic_error_pages!
        ::Rails.application.config.exceptions_app = ::Rails.application.routes
        @using_dynamic_error_pages = true
      end

      def protect_university_trademarks!
        return if using_university_trademarks

        raise 'Not opted in to university trademarks'
      end

      private

      def trademark_root = ::UMTS::Rails::Engine.root.join('app/trademarks/')

      def trademark_paths = ::Dir.glob(trademark_root.join('**/*')).reject { |path| ::File.directory?(path) }
    end
  end
end
