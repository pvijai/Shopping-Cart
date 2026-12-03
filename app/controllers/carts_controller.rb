class CartsController < ApplicationController
  before_action :set_requested_cart, only: %i[ show edit update destroy ]

  # GET /carts or /carts.json
  def index
    @carts = Cart.all
  end

  # GET /carts/1 or /carts/1.json
  def show
    redirect_to root_path, alert: "Not your cart" unless params[:id].to_i == @cart.id


  end

  # GET /carts/new
  def new
    @cart = Cart.new
  end

  # GET /carts/1/edit
  def edit
  end

  # POST /carts or /carts.json
  def create
    @cart = Cart.new(cart_params)

    respond_to do |format|
      if @cart.save
        format.html { redirect_to @cart, notice: "Cart was successfully created." }
        format.json { render :show, status: :created, location: @cart }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @cart.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /carts/1 or /carts/1.json
  def update
    if @cartprod.update(cartprod_params)
      redirect_to cart_path(@cart), notice: "Cart updated"
    else
      redirect_to cart_path(@cart), alert: "Quantity must be 1 or more"
    end
  end

  # DELETE /carts/1 or /carts/1.json
  def destroy
  @cartprod.destroy!
  redirect_to cart_path(@cart), notice: "Item removed"
  end

  private
    # Use callbacks to share common setup or constraints between actions.

    def set_requested_cart
      @requested_cart = Cart.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def cart_params
      params.fetch(:cart, {})
    end
end
