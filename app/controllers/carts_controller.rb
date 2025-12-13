class CartsController < ApplicationController
  def show
    @order = current_order(create_if_missing: false)
  end

  def add
    product = Product.find(params[:product_id])
    order = current_order
    quantity = normalized_quantity(params[:quantity])

    item = order.order_items.find_or_initialize_by(product: product)
    item.quantity = item.quantity.to_i + quantity if item.persisted?
    item.price = product.price

    if item.save
      order.recalculate_total!
      redirect_to cart_path, notice: "Товар додано до корзини."
    else
      redirect_to product_path(product), alert: item.errors.full_messages.to_sentence
    end
  end

  def update
    order = current_order
    item = order.order_items.find(params[:item_id])
    quantity = normalized_quantity(params[:quantity])

    if item.update(quantity: quantity)
      order.recalculate_total!
      redirect_to cart_path, notice: "Кількість оновлено."
    else
      redirect_to cart_path, alert: item.errors.full_messages.to_sentence
    end
  end

  def remove
    order = current_order
    item = order.order_items.find(params[:item_id])
    item.destroy
    order.recalculate_total!
    redirect_to cart_path, notice: "Товар видалено з корзини."
  end

  private

  def normalized_quantity(raw)
    qty = raw.to_i
    qty.positive? ? qty : 1
  end
end
