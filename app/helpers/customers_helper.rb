module CustomersHelper
  def human_payment_method(payment_method_type)
    mapping = {
      "BankSlipPayment" => "Boleto Bancário",
      "CreditCardPayment" => "Cartão de Crédito",
      "PixPayment"    => "PIX"
    }

    key = payment_method_type.to_s.demodulize
    mapping[key] || key.gsub("Payment", "").humanize
  end
end
