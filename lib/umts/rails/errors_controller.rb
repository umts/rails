# frozen_string_literal: true

module UMTS
  module Rails
    module ErrorsController
      extend ActiveSupport::Concern

      def show
        @code = params[:code]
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
