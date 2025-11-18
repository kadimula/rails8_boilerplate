# frozen_string_literal: true

class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy

  attr_readonly :admin

  generates_token_for :email_confirmation

  normalizes :email_address, with: ->(e) { e.strip.downcase }
end
