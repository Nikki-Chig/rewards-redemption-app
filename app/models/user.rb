class User < ApplicationRecord
  has_many :redemptions, dependent: :restrict_with_error

  validates :points_balance, numericality: { greater_than_or_equal_to: 0 }
end
