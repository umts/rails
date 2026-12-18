# frozen_string_literal: true

class SettingsPolicy < ApplicationPolicy
  def manage? = true
end
