class CreateLineIteams < ActiveRecord::Migration[8.1]
  def change
    create_table :line_iteams do |t|
      t.references :order, null: false, foreign_key: true
      t.string :sku, null: false
      t.integer :quantity, null: false
      t.boolean :original, null: false, default: true

      t.timestamps
    end
  end
end
