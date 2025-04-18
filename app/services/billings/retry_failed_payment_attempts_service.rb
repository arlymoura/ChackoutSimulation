# app/services/billing/retry_failed_bills.rb
module Billings
  class RetryFailedPaymentAttemptsService < ApplicationService

    def initialize(invoice:)
      @invoice = invoice
      @customer = invoice.customer
    end

    def call
      attempt = @invoice.payment_attempts.create!(status: :processing, payment_method: @customer.payment_method_type)
      result = Billings::ProcessPaymentAttemptService.call(**{payment_attempt: attempt})
      return failure(error: "Failed to retry payment attempt") unless result.success?

      success(invoice: @invoice, payment_attempt: attempt)
    rescue => e
      failure(error: e.message)
    end

  end
end
