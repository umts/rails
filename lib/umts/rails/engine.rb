# frozen_string_literal: true

module UMTS
  module Rails
    class Engine < ::Rails::Engine
      initializer 'umts-auth.action_policy' do
        ::Rails.application.config.action_dispatch.rescue_responses['ActionPolicy::Unauthorized'] = :forbidden
      end

      initializer 'umts-rails.asset' do
        ::Rails.application.config.assets.paths += [
          ::Rails.root.join('node_modules/@fontsource/public-sans/files'),
          ::Rails.root.join('node_modules/@fortawesome/fontawesome-free/webfonts')
        ]
      end

      initializer 'umts-rails.inflection' do
        ::ActiveSupport::Inflector.inflections do |inflect|
          inflect.acronym 'UMTS'
        end
      end

      initializer 'umts-rails.kaminari-config' do
        next unless defined?(::Kaminari) # simplecov:disable branch

        Kaminari.configure do |config|
          config.default_per_page = 50
          config.window = 3
          config.outer_window = 1
        end
      end

      initializer 'umts-rails.kaminari-views' do
        next unless defined?(::Kaminari) # simplecov:disable branch

        ::ActiveSupport.on_load(:action_controller) do
          self.view_paths = view_paths.reject do |view_path|
            view_path.path.to_s.starts_with?(::Kaminari::Engine.root.to_s)
          end
        end
      end
    end
  end
end
