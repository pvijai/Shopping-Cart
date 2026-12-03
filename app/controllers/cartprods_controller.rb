class CartprodsController < ApplicationController
  before_action :set_cartprod, only: %i[update destroy]

  # POST /cartprods?product_id=1
  # Adds one unit of the product to the current cart.
  def create
    product = Product.find(params[:product_id])
    @cartprod = @cart.cartprods.find_or_initialize_by(product: product)

    if @cartprod.new_record?
      @cartprod.quantity = 1
    else
      @cartprod.quantity += 1
    end

    if @cartprod.save
      redirect_to cart_path(@cart), notice: "Added to cart"
    else
      redirect_to product, alert: @cartprod.errors.full_messages.to_sentence
    end
  end

  # PATCH /cartprods/1
  # Changes the quantity of a line in the current cart.
  def update
    if @cartprod.update(cartprod_params)
      redirect_to cart_path(@cart), notice: "Cart updated"
    else
      redirect_to cart_path(@cart), alert: "Quantity must be 1 or more"
    end
  end

  # DELETE /cartprods/1
  def destroy
    @cartprod.destroy!
    redirect_to cart_path(@cart), notice: "Item removed", status: :see_other
  end

  private

  # Looks the line up inside the current cart only, so a shopper
  # can never change or remove items from someone else's cart.
  def set_cartprod
    @cartprod = @cart.cartprods.find(params.expect(:id))
  end

  # Only the quantity may be changed from the form.
  def cartprod_params
    params.expect(cartprod: [:quantity])
  end
end
