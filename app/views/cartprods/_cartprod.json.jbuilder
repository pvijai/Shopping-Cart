json.extract! cartprod, :id, :cart_id, :product_id, :quantity, :created_at, :updated_at
json.url cartprod_url(cartprod, format: :json)
