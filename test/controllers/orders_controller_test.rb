require "test_helper"

class OrdersControllerTest < ActionDispatch::IntegrationTest

   Rspec.describe "Order detail", type: :model do 
    let (valid_parmas) do 
    {external_id: "order-1", placed_at: Time.current,  
      line_iteams: [{sku: "Product 1", quantity: 2}, {sku: "Product-2", quantity: 3}]}     
  end

  it "create a new order" do 
   expect {post "orders": params: valid_parmas}
   expect(response).to status: :ok 
end


 