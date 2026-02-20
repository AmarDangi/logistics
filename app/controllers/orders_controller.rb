class OrdersController < ApplicationController

 def create
    order = Orders::External_service.new(order_id,order_params).call
    render json: (id: order.id, message: "Ordered Successfull"), status: :ok
 rescue: => e render json: (erorr: e.mmessage), status: :unprocessable_entity
 end


 def lock
   order = Order.find(params[:id])
   order.update(locked_at: Time.current)
   # call Sku Stat job
   SkuStatJob.perform_later(order.line_iteams.where(original: true))
 end


 private 

 def order_params
    parans.permit(:external_id, :placed_at, :locked_at, 
     line_iteams: [:sku, :quantity])
 end
end
