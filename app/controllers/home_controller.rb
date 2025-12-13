class HomeController < ApplicationController
  def index
    @categories = Category.order(:name).limit(6)
    @products = Product.includes(:category).order(created_at: :desc).limit(8)
  end
end
