class CreateOrders < ActiveRecord::Migration[8.0]
  def change
    create_table :orders do |t|
      t.references :user, null: true, foreign_key: true
      t.decimal :total_price, precision: 10, scale: 2, default: 0, null: false
      t.integer :status, default: 0, null: false
      t.jsonb :delivery_data, default: {}, null: false
      t.string :payment_status, default: "pending", null: false

      t.timestamps
    end
  end
end
