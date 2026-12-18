# frozen_string_literal: true

class DemosController < ApplicationController
  def index
    authorize!
  end

  def show
    authorize!
    @feature = params[:id]
  end
end
