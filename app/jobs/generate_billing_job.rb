# app/jobs/generate_billing_job.rb
class GenerateBillingJob
  include Sidekiq::Job

  def perform
    customers.find_each do |customer|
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

  def customers
    Customer.where(due_day: Date.current.day)
        .where.not(query_string, Date.current.month)
  end

  def query_string
    "EXISTS (SELECT 1 FROM invoices WHERE invoices.customer_id = customers.id AND EXTRACT(MONTH FROM invoices.due_date) = ?)"
  end
end
