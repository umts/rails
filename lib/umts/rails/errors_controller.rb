# frozen_string_literal: true

module UMTS
  module Rails
    module ErrorsController
      extend ActiveSupport::Concern

      included do
        skip_forgery_protection
        wrap_parameters false
      end

      def show
        @code = request.path_parameters[:code]
        @name = Rack::Utils::HTTP_STATUS_CODES[@code]
        @description = t("umts.errors.#{@code}", default: t('umts.errors.default'))
        respond_to do |format|
          format.html { render 'umts/errors/show', status: @code }
          format.any { head @code }
        end
      end
    end
  end
end
