# app/payment_methods/base_payment_method.rb
module PaymentMethods
  class BasePaymentMethod < ApplicationService
    include CustomersHelper

    def identifier
      self.class.name.split("::").last.demodulize
    end

    def name
      human_payment_method(identifier)
    end
  end
end
