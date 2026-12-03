class OrdersController < ApplicationController
  before_action :require_login
  before_action :set_order, only: [:show]

  # GET /orders
  def index
    @orders = if current_user.admin?
      Order.order(created_at: :desc)
    else
      current_user.orders.order(created_at: :desc)
    end
  end

  # GET /orders/1
  def show
  end

  # GET /orders/new
  def new
    if @cart.cartprods.empty?
      redirect_to root_path, alert: "Your cart is empty"
    else
      @order = Order.new(name: current_user.name, email: current_user.email)
    end
  end

  # POST /orders
  def create
    return redirect_to(root_path, alert: "Your cart is empty") if @cart.cartprods.empty?

    @order = Order.new(order_params)
    @order.user = current_user
    @order.card_last4 = @order.card_number.to_s.gsub(/\D/, "").last(4)
  
    if @order.save(context: :checkout)
      @cart.cartprods.update_all(order_id: @order.id)
      session.delete(:cart_id)
      redirect_to @order, notice: "Payment accepted. Your order has been placed!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def set_order
    @order = Order.find(params[:id])
    unless @order.user == current_user || current_user.admin?
      redirect_to root_path, alert: "Not authorized"
    end
  end

  def order_params
    params.expect(order: [:name, :email, :address,
    :card_name, :card_number, :card_expiry, :card_cvv])
  end
end