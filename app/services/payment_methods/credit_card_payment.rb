# app/services/payment_methods/credit_card_payment.rb
module PaymentMethods
  class CreditCardPayment < PaymentMethods::BasePaymentMethod
    def initialize(customer:)
      @customer = customer
    end

    def call
      puts "Cartão debitado de #{customer.name}"
      success
    end

    private

    attr_reader :customer
  end
end
