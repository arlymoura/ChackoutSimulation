# app/services/billings/generate_invoice_for_customer.rb
module Billings
  class GenerateInvoiceForCustomerService < ApplicationService
    attr_reader :customer

    def initialize(customer:)
      @customer = customer
    end

    def call
      return failure(error: "Invoice already exists for this month") if invoice_exists?

      invoice = customer.invoices.create!(due_date: due_date)
      attempt = invoice.payment_attempts.create!(status: :processing, payment_method: customer.payment_method_type)

      success(invoice: invoice, payment_attempt: attempt)
    rescue => e
      failure(error: e.message)
    end

    private

    def invoice_exists?
      customer.invoices.exists?(due_date: due_date)
    end

    def due_date
      Date.current.end_of_day
    end
  end
end
