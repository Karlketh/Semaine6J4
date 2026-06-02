class User < ApplicationRecord
  has_many :gossips
  has_many :comments
  has_many :likes

  has_secure_password

  validates :first_name, presence: true
  validates :last_name, presence: true
  validates :email, presence: true, uniqueness: true
  validates :password, length: { minimum: 6 }, allow_nil: true
end