class Admin::ProductsController < Admin::BaseController
  before_action :set_product, only: %i[show edit update destroy]
  before_action :load_categories, only: %i[new edit create update]

  def index
    @products = Product.includes(:category).order(created_at: :desc)
  end

  def show; end

  def new
    @product = Product.new
  end

  def edit; end

  def create
    @product = Product.new(product_params)
    assign_properties_from_json(@product)
    if @product.save
      attach_images
      redirect_to admin_product_path(@product), notice: "Товар створено."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    @product.assign_attributes(product_params)
    assign_properties_from_json(@product)
    if @product.errors.empty? && @product.save
      attach_images
      redirect_to admin_product_path(@product), notice: "Товар оновлено."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @product.destroy
    redirect_to admin_products_path, notice: "Товар видалено."
  end

  private

  def set_product
    @product = Product.find(params[:id])
  end

  def load_categories
    @categories = Category.order(:name)
  end

  def product_params
    params.require(:product).permit(
      :name,
      :sku,
      :price,
      :description,
      :category_id,
      :image_url,
      :properties_json,
      properties: {}
    )
  end

  def attach_images
    return unless params[:product][:images].present?

    @product.images.attach(params[:product][:images])
  end

  def assign_properties_from_json(product)
    raw_json = params.dig(:product, :properties_json)
    return if raw_json.blank?

    begin
      parsed = JSON.parse(raw_json)
      unless parsed.is_a?(Hash)
        product.errors.add(:properties, "має бути JSON-об'єктом")
        return
      end
      product.properties = parsed
    rescue JSON::ParserError
      product.errors.add(:properties, "некоректний JSON")
    end
  end
end
