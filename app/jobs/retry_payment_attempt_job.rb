# app/jobs/retry_payment_attempt_job.rb
class RetryPaymentAttemptJob
  include Sidekiq::Job
  sidekiq_options queue: :retry_payment_attempt, retry: false

  ATTEMPTS_LIMIT = 3

  def perform
    retry_invoices.find_each do |invoice|
      result = Billings::RetryFailedPaymentAttemptsService.call(invoice: invoice)
      create_logger_error(invoice, result) unless result.success?
    end
    true
  end

  def retry_invoices
    Invoice.joins(:payment_attempts)
      .where(paid: false)
      .group('invoices.id')
      .having('COUNT(payment_attempts.id) <= ?', ATTEMPTS_LIMIT)
  end

  def create_logger_error(invoice, result)
    Rails.logger.error("Failed to retry payment attempt for invoice #{invoice.id}: #{result.data[:error] || result.data}")
  end
end
