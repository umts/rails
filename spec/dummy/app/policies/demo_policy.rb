# frozen_string_literal: true

class DemoPolicy < ApplicationPolicy
  def index? = true

  def manage? = true
end
