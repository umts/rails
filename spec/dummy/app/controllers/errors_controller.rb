# frozen_string_literal: true

class ErrorsController < ApplicationController
  include UMTS::Rails::Errors

  skip_verify_authorized
end
