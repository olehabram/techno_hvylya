class ProductsController < ApplicationController
  def index
    @categories = Category.order(:name)
    @products = Product.includes(:category)
    @products = @products.search(params[:q])
    @products = @products.where(category_id: params[:category_id]) if params[:category_id].present?

    if params[:properties].present?
      params[:properties].each do |key, value|
        next if value.blank?

        @products = @products.where("properties ->> ? = ?", key, value)
      end
    end

    @products = @products.order(created_at: :desc)
  end

  def show
    @product = Product.includes(reviews: :user).find(params[:id])
    @review = Review.new
    @related_products = Product.where(category_id: @product.category_id).where.not(id: @product.id).limit(4)
  end
end
