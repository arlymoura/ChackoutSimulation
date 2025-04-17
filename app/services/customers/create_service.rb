module Customers
  class CreateService < ApplicationService
    def initialize(params)
      @params = params
    end

    def call
      customer = Customer.new(@params)

      if customer.save
        success(customer: customer)
      else
        failure(errors: customer.errors.full_messages)
      end
    end
  end
end
