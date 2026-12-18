# frozen_string_literal: true

class UserPolicy < ApplicationPolicy
  def manage? = user == record
end
