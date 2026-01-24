class Reward < ApplicationRecord
  has_many :redemptions, dependent: :restrict_with_error

  validates :name, presence: true
  validates :cost_points, numericality: { greater_than: 0 }
  validates :quantity_available, numericality: { greater_than_or_equal_to: 0 }

  scope :available, -> { where(active: true).where("quantity_available > 0") }
end
