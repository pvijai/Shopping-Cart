class Cartprod < ApplicationRecord
  belongs_to :cart
  belongs_to :product
  belongs_to :order, optional: true

  validates :quantity, numericality: { only_integer: true, greater_than: 0 }

  def subtotal
    product.price * quantity
  end
end