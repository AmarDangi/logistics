class Order < ApplicationRecord

    has_manu :line_iteams, dependent: :destroy

     def edit_order?
      locked_at.nil? && created_ad >= 15.minutes.agp
     end


end
