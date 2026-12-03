class Cart < ApplicationRecord
  has_many :cartprods, dependent: :destroy

    def total
    cartprods.includes(:product).sum(&:subtotal)
    end
    
end
