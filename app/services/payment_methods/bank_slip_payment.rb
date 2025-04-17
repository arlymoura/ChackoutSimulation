# app/services/payment_methods/bank_slip_payment.rb
module PaymentMethods
  class BankSlipPayment < PaymentMethods::BasePaymentMethod
    def initialize(customer:)
      @customer = customer
    end

    def call
      puts "Boleto emitido para #{customer.name}"
      success
    end

    private

    attr_reader :customer
  end
end
