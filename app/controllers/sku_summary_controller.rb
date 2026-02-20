class SkuSummaryController < ApplicationController

   def show 
      status = SkuStat.where(sku: params[:sku]).order(:week)

      render json: {sku: params[:sku], summary: status.map {|status| {week: status.week, total_quantity: status.total_quantity}}}
   end
end


