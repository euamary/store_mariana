class Product < ApplicationRecord
  include Notifications

  has_rich_text :description
  has_one_attached :featured_image

  validates :name, presence: { message: "cannot be blank!" }
  PRICE_UNITS = %w[unit slice kg].freeze

  validates :price_unit, inclusion: { in: PRICE_UNITS }
  validates :price, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
  validates :inventory_count, numericality: { greater_than_or_equal_to: 0 }
end
