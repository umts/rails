# frozen_string_literal: true

class ApplicationMailer < ActionMailer::Base
  default from: 'umts@admin.umass.edu'
  layout 'umts/mailer'
end
