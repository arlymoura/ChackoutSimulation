# app/services/billings/process_payment_attempt.rb
module Billings
  class ProcessPaymentAttemptService < ApplicationService
    def initialize(payment_attempt:)
      @payment_attempt = payment_attempt
      @customer = payment_attempt.customer
    end

    def call
      payment_method_class = find_payment_method
      return failure_payment_method_not_found unless payment_method_class

      result = payment_method_class.call
      return failure_process_payment_attempt unless result.success?

      success_process_payment_attempt
    rescue => e
      @payment_attempt.update!(status: :failed, error_message: e.message, attempted_at: Time.current)
      failure(error: e.message)
    end


    private

    def find_payment_method
      @find_payment_method ||= PaymentMethodLoader.find_payment_method_by_customer(@customer)
    end

    def failure_payment_method_not_found
      @payment_attempt.update!(status: :failed, error_message: "Método de pagamento não encontrado", attempted_at: Time.current)
      @payment_attempt.invoice.update!(paid: false)

      failure(error: "Método de pagamento não encontrado")
    end

    def success_process_payment_attempt
      @payment_attempt.update!(status: :success, attempted_at: Time.current)
      @payment_attempt.invoice.update!(paid: true, paid_at: Time.current)

      success
    end

    def failure_process_payment_attempt
      @payment_attempt.update!(status: :failed, error_message: "Erro ao processar pagamento", attempted_at: Time.current)
      @payment_attempt.invoice.update!(paid: false)

      failure(error: "Erro ao processar pagamento")
    end
  end
end
