require "base64"
require "digest"

class LiqpayService
  ACTION_URL = "https://www.liqpay.ua/api/3/checkout"

  def initialize(public_key: ENV.fetch("LIQPAY_PUBLIC_KEY", "demopublic"), private_key: ENV.fetch("LIQPAY_PRIVATE_KEY", "demoprivate"))
    @public_key = public_key
    @private_key = private_key
  end

  def generate_form(order)
    payload = {
      version: 3,
      action: "pay",
      public_key: @public_key,
      amount: order.total_price.to_f,
      currency: "UAH",
      description: "Оплата замовлення ##{order.id}",
      order_id: order.id,
      result_url: url_helpers.order_url(order, **default_url_options),
      server_url: url_helpers.liqpay_callback_orders_url(**default_url_options, order_id: order.id)
    }

    data = Base64.strict_encode64(payload.to_json)
    signature = Base64.strict_encode64(Digest::SHA1.digest(@private_key + data + @private_key))

    { action_url: ACTION_URL, data: data, signature: signature, payload: payload }
  end

  private

  def url_helpers
    Rails.application.routes.url_helpers
  end

  def default_url_options
    Rails.application.config.action_mailer.default_url_options || { host: "localhost", port: 3000 }
  end
end
