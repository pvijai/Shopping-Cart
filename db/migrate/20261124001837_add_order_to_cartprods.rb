class AddOrderToCartprods < ActiveRecord::Migration[8.1]
  def change
    add_reference :cartprods, :order, null: true, foreign_key: true
  end
end
