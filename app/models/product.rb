class Product < ApplicationRecord
  belongs_to :category

  has_many :order_items, dependent: :destroy
  has_many :orders, through: :order_items
  has_many :reviews, dependent: :destroy

  has_many_attached :images

  validates :name, :sku, :price, :category, presence: true
  validates :sku, uniqueness: true
  validates :price, numericality: { greater_than: 0 }

  scope :search, lambda { |query|
    return all if query.blank?

    where("products.name ILIKE :q OR products.sku ILIKE :q", q: "%#{query}%")
  }

  def average_rating
    return 0.0 if reviews.empty?

    reviews.average(:rating).to_f.round(1)
  end
end
