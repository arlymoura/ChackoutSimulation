# app/jobs/generate_billing_job.rb
class GenerateBillingJob
  include Sidekiq::Job

  def perform
    customers.each do |customer|
      result = Billings::GenerateInvoiceForCustomerService.call(customer: customer)

      if result.success?
        payment_attempt = result.data[:payment_attempt]
        ProcessPaymentAttemptJob.perform_async(payment_attempt.id)
      else
        Rails.logger.error "Erro ao gerar fatura para #{customer.id}: #{result.data[:error] || result.data}"
      end
      true
    end
  end

  # This version of the method is more efficient, but from is a Postgres specific method
  # def customers
  #   Customer.includes(:invoice)
  #       .where(due_day: Date.current.day)
  #       .where.not(
  #         "EXISTS (SELECT 1 FROM invoices WHERE invoices.customer_id = customers.id AND EXTRACT(MONTH FROM invoices.due_date) = ?)",
  #          Date.current.month
  #       )
  # end

  # This version of the method is less efficient, but more portable
  def customers
    Customer.includes(:invoices)
        .where(due_day: Date.current.day)
        .select do |customer|
          customer.invoices.none? { |invoice| invoice.due_date&.month == Date.current.month }
        end
  end
end
