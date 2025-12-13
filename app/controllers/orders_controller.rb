class OrdersController < ApplicationController
  before_action :authenticate_user!, only: %i[index]
  before_action :set_order, only: %i[show]
  skip_before_action :verify_authenticity_token, only: %i[liqpay_callback]

  def new
    @order = current_order(create_if_missing: false)
    if @order.nil? || @order.order_items.empty?
      redirect_to products_path, alert: "Корзина порожня. Додайте товари, щоб оформити замовлення."
    else
      @order.recalculate_total!
    end
  end

  def create
    @order = current_order(create_if_missing: false)
    unless @order
      redirect_to cart_path, alert: "Корзина порожня. Додайте товари." and return
    end

    if @order.order_items.empty?
      redirect_to cart_path, alert: "Корзина порожня. Додайте товари." and return
    end

    @order.delivery_data = delivery_params.to_h
    @order.payment_status = "pending"
    @order.status = :new
    @order.user ||= current_user
    @order.recalculate_total!

    if @order.save
      session.delete(:order_id)
      session[:recent_order_id] = @order.id
      redirect_to order_path(@order), notice: "Замовлення створено. Дякуємо за покупку!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def index
    @orders = current_user.orders.order(created_at: :desc)
  end

  def show
    unless can_view_order?(@order)
      redirect_to new_user_session_path, alert: "Увійдіть, щоб переглянути замовлення."
      return
    end

    @liqpay_payload = LiqpayService.new.generate_form(@order)
  end

  def nova_poshta_cities
    render json: NovaPoshtaService.new.cities(params[:query])
  end

  def nova_poshta_warehouses
    render json: NovaPoshtaService.new.warehouses(params[:city_ref])
  end

  def liqpay_callback
    order = Order.find_by(id: params[:order_id])
    if order
      order.update(status: :completed, payment_status: "paid")
      head :ok
    else
      head :not_found
    end
  end

  private

  def set_order
    @order = Order.find(params[:id])
  end

  def can_view_order?(order)
    return true if current_user&.admin?
    return true if order.user_id.present? && order.user_id == current_user&.id

    session[:recent_order_id].to_i == order.id
  end

  def delivery_params
    params.require(:order).permit(
      :full_name,
      :email,
      :phone,
      :city,
      :delivery_type,
      :warehouse,
      :address,
      :comment,
      :payment_method
    )
  end
end
