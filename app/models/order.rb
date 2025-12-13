class Order < ApplicationRecord
  belongs_to :user, optional: true

  has_many :order_items, dependent: :destroy
  has_many :products, through: :order_items

  enum :status, {
    draft: 0,
    new: 1,
    in_progress: 2,
    shipped: 3,
    completed: 4,
    cancelled: 5
  }, prefix: true

  validates :total_price, numericality: { greater_than_or_equal_to: 0 }

  def recalculate_total!
    update!(total_price: order_items.sum("quantity * price"))
  end
end
