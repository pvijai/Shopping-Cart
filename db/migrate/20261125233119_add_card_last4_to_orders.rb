class AddCardLast4ToOrders < ActiveRecord::Migration[8.1]
  def change
    add_column :orders, :card_last4, :string
  end
end
