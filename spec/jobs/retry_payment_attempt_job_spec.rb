require 'rails_helper'
require 'sidekiq/testing'

RSpec.describe RetryPaymentAttemptJob, type: :job do
  let!(:invoice) { create(:invoice, paid: false) }
  let!(:payment_attempt) { create(:payment_attempt, invoice: invoice, status: :failed) }

  before do
    allow(Billings::RetryFailedPaymentAttemptsService).to receive(:call).and_return(service_result)
    allow(Rails.logger).to receive(:error)
  end

  subject(:job) { described_class.new }

  describe '#perform' do
    context 'when retry is successful' do
      let(:service_result) { ApplicationService::Result.new(true) }

      it 'calls the retry service for each invoice' do
        expect(Billings::RetryFailedPaymentAttemptsService).to receive(:call).with(invoice: invoice)
        expect(Rails.logger).not_to receive(:error)
        job.perform
      end
    end

    context 'when retry fails' do
      let(:service_result) { ApplicationService::Result.new(false, error: 'Erro ao tentar novamente') }

      it 'logs an error for the invoice' do
        expect(Billings::RetryFailedPaymentAttemptsService).to receive(:call).with(invoice: invoice)
        expect(Rails.logger).to receive(:error).with("Failed to retry payment attempt for invoice #{invoice.id}: #{service_result.data[:error]}")
        job.perform
      end
    end
  end
end
