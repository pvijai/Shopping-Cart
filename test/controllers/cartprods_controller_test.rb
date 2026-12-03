require "test_helper"

class CartprodsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @cartprod = cartprods(:one)
  end

  test "should get index" do
    get cartprods_url
    assert_response :success
  end

  test "should get new" do
    get new_cartprod_url
    assert_response :success
  end

  test "should create cartprod" do
    assert_difference("Cartprod.count") do
      post cartprods_url, params: { cartprod: { cart_id: @cartprod.cart_id, product_id: @cartprod.product_id, quantity: @cartprod.quantity } }
    end

    assert_redirected_to cartprod_url(Cartprod.last)
  end

  test "should show cartprod" do
    get cartprod_url(@cartprod)
    assert_response :success
  end

  test "should get edit" do
    get edit_cartprod_url(@cartprod)
    assert_response :success
  end

  test "should update cartprod" do
    patch cartprod_url(@cartprod), params: { cartprod: { cart_id: @cartprod.cart_id, product_id: @cartprod.product_id, quantity: @cartprod.quantity } }
    assert_redirected_to cartprod_url(@cartprod)
  end

  test "should destroy cartprod" do
    assert_difference("Cartprod.count", -1) do
      delete cartprod_url(@cartprod)
    end

    assert_redirected_to cartprods_url
  end
end
