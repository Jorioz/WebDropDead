class User < ApplicationRecord
  validates :username, :email, :password, presence: true
  validates :email, uniqueness: { case_sensitive: false }

  normalizes :email, with: ->(email) { email.strip.downcase }
end
