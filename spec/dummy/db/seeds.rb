# frozen_string_literal: true

return unless Rails.env.development?

3.times { |n| FactoryBot.create(:user, entra_uid: "seeded-#{n}") }
