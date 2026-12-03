json.extract! order, :id, :name, :email, :address, :user_id, :created_at, :updated_at
json.url order_url(order, format: :json)
