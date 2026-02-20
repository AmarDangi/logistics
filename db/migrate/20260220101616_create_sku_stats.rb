class CreateSkuStats < ActiveRecord::Migration[8.1]
  def change
    create_table :sku_stats do |t|
      t.string :sku, null: false
      t.string :week, null: false
      t.integer :total_quantity

      t.timestamps
    end
  end
end
