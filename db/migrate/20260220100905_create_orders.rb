class CreateOrders < ActiveRecord::Migration[8.1]
  def change
    create_table :orders do |t|
      t.string :external_id, null: false
      t.datetime :placed_at, null: false
      t.datetime :locked_at
      t.timestamps
    end
  end
end
