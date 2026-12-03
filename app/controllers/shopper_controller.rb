class ShopperController < ApplicationController
  def index
    @products = Product.all
    if params[:q].present?
      term = "%#{Product.sanitize_sql_like(params[:q])}%"
      @products = @products.where("name LIKE :t OR description LIKE :t", t: term)
    end
  end
end
