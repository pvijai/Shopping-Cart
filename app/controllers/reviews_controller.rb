class ReviewsController < ApplicationController
  before_action :require_login
  before_action :set_product
  before_action :set_review, only: [:edit, :update, :destroy]
  before_action :require_owner, only: [:edit, :update, :destroy]

  def create
    @review = @product.reviews.build(review_params)
    @review.user = current_user            # from the session, never from the form

    if @review.save
      redirect_to @product, notice: "Thanks for your review!"
    else
      redirect_to @product, alert: @review.errors.full_messages.to_sentence
    end
  end

  def edit
  end

  def update
    if @review.update(review_params)
      redirect_to @product, notice: "Review updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @review.destroy
    redirect_to @product, notice: "Review deleted.", status: :see_other
  end

  private

  def set_product
    @product = Product.find(params[:product_id])
  end

  def set_review
    @review = @product.reviews.find(params[:id])
  end

  def require_owner
    unless @review.user == current_user
      redirect_to @product, alert: "You can only change your own reviews."
    end
  end

  def review_params
    params.expect(review: [:rating, :comment])    # no :user_id, no :product_id
  end
end