# frozen_string_literal: true

UMTS::Rails.use_dynamic_error_pages!
UMTS::Rails.use_university_trademarks!
UMTS::Rails.use_oauth!

UMTS::Rails.development_login_users = lambda {
  {
    'Seeded' => User.where(User.arel_table[:entra_uid].matches('seeded-%')),
    'Other' => User.where.not(User.arel_table[:entra_uid].matches('seeded-%'))
  }
}
