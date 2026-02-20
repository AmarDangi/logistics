class Orders::External_service
 
    def initialize(params)
       @params = params
    end

    def call
      Order.transaction do 
        order = Order.lock.find_by(external_id: @params[:external_id])

        if order.present?
        raise Error, "Order Locked" unless order.edit_order?
        order.line_iteams.update_all(original: false)
        else 
        order = Order.create(external_id:  @params[:external_id], placed_at: @params[:placed_at])
        end
        @params[:line_items].each  do |liine_iteam|
          order.line_item.create(sku: line_iteam[:sku], quantity: line_iteam[:quantity], original: true)
        end

        SkuStatJob.perform_later(order.line_iteams.where(original: true))
        order 
      end
  end
end