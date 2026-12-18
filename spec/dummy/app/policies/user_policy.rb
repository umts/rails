# frozen_string_literal: true

class UserPolicy
  def manage? = user == record
end
