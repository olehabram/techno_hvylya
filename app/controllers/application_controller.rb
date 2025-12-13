class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  before_action :load_current_order

  helper_method :current_order

  private

  def load_current_order
    return unless session[:order_id]

    @current_order = Order.status_draft.find_by(id: session[:order_id])
    unless @current_order
      session.delete(:order_id)
      return
    end

    @current_order.update(user: current_user) if current_user && @current_order.user.nil?
  end

  def current_order(create_if_missing: true)
    return @current_order if @current_order

    @current_order = Order.status_draft.find_by(id: session[:order_id])

    if @current_order.nil? && create_if_missing
      @current_order = Order.create!(user: current_user, status: :draft)
      session[:order_id] = @current_order.id
    end

    @current_order
  end

  def authenticate_admin!
    authenticate_user!
    return if current_user&.admin?

    redirect_to root_path, alert: "Недостатньо прав для доступу до адмін-панелі."
  end
end
