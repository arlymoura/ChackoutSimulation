# app/jobs/process_payment_attempt_job.rb
class ProcessPaymentAttemptJob
  include Sidekiq::Job
  sidekiq_options queue: :process_payment_attempt, retry: false

  def perform(payment_attempt_id)
    attempt = PaymentAttempt.find(payment_attempt_id)
    result =  Billings::ProcessPaymentAttemptService.call(payment_attempt: attempt)
    create_logger_error(attempt.invoice, result) unless result.success?
    true
  end


  def create_logger_error(invoice, result)
    Rails.logger.error("Failed to retry payment attempt for invoice #{invoice.id}: #{result.data[:error] || result.data}")
  end
end
