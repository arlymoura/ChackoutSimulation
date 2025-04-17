module Customers
  class DestroyService < ApplicationService
    def initialize(customer)
      @customer = customer
    end

    def call
      if @customer.destroy
        success(customer: @customer)
      else
        failure(errors: @customer.errors.full_messages)
      end
    end
  end
end
