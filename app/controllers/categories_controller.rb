class CategoriesController < ApplicationController
  def index
    @categories = Category.order(:name)
  end

  def show
    @category = Category.find_by!(slug: params[:slug])
    @products = @category.products.includes(:category).order(created_at: :desc)
  end
end
