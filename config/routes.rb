# frozen_string_literal: true

Rails.application.routes.draw do
  if UMTS::Rails.using_dynamic_error_pages
    Rack::Utils::HTTP_STATUS_CODES.each_key do |code|
      next if code < 400

      match "/#{code}", to: 'errors#show', via: :all, defaults: { code: code }
    end
  end
end
