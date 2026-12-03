class User < ApplicationRecord
  has_many :products

  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :password, confirmation: { case_sensitive: true }
end
