# frozen_string_literal: true

class SettingsController < ApplicationController
  def update
    authorize!
    session[:layout] = params[:layout].presence if params.key?(:layout)
    session[:flash] = params[:flash].presence if params.key?(:flash)
    redirect_back_or_to root_path
  end
end
