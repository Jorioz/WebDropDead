class User < ApplicationRecord
  has_many :games, -> { order(:created_at, :id) }, dependent: :destroy

  validates :username, :email, :password, presence: true
  validates :email, uniqueness: { case_sensitive: false }

  normalizes :email, with: ->(email) { email.strip.downcase }
end
