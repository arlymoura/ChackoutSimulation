module Customers
  class UpdateService < ApplicationService
    def initialize(customer, params)
      @customer = customer
      @params = params
    end

    def call
      if @customer.update(@params)
        success(customer: @customer)
      else
        failure(errors: @customer.errors.full_messages)
      end
    end
  end
end
