class CheckoutController < ApplicationController
  def new
  end
  
  def recibo
      @order = Order.last
  end

  def create
    customer = Stripe::Customer.create({
      email: params[:email],
      name: params[:name],
      source: params[:stripeToken]
    })

    charge = Stripe::Charge.create({
      customer: customer.id,
      amount: 5000,
      currency: 'brl',
      description: 'Pagamento único'
    })

    Order.create!(
      name: params[:name],
      email: params[:email],
      amount: 5000,
      status: 'paid',
      stripe_charge_id: charge.id,
      receipt_url: charge.receipt_url
    )

    redirect_to recibo_path

  rescue Stripe::CardError => e
    flash[:alert] = e.message
    render :new
  end
end