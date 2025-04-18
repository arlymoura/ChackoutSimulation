require 'rails_helper'

RSpec.describe ProcessPaymentAttemptJob, type: :job do
  describe '#perform' do
    let(:invoice) { create(:invoice) }
    let(:payment_attempt) { create(:payment_attempt, invoice: invoice) }

    before do
      allow(Billings::ProcessPaymentAttemptService).to receive(:call).and_return(result)
    end

    context 'when the payment attempt is processed successfully' do
      let(:result) { ApplicationService::Result.new(true, {}) }

      it 'calls the payment attempt service with the correct attempt' do
        described_class.new.perform(payment_attempt.id)
        expect(Billings::ProcessPaymentAttemptService).to have_received(:call).with(payment_attempt: payment_attempt)
      end

      it 'does not log an error' do
        expect(Rails.logger).not_to receive(:error)
        described_class.new.perform(payment_attempt.id)
      end
    end

    context 'when the payment attempt processing fails' do
      let(:result) { ApplicationService::Result.new(false, error: 'Erro no pagamento') }

      it 'logs the error' do
        expect(Rails.logger).to receive(:error).with("Failed to retry payment attempt for invoice #{invoice.id}: #{result.data[:error]}")
        described_class.new.perform(payment_attempt.id)
      end
    end
  end
end
