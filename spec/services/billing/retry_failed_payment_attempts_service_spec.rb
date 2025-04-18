require "rails_helper"

RSpec.describe Billings::RetryFailedPaymentAttemptsService, type: :service do
  subject(:service_call) { described_class.call(**params) }
  let(:params) { {} }

  describe "#call" do
    let(:customer) { create(:customer, payment_method_type: "BankSlipPayment") }
    let!(:invoice) { create(:invoice, customer: customer, paid: false) }
    let!(:payment_attempt) { create(:payment_attempt, invoice: invoice, status: :failed) }
    let(:params) { { invoice: invoice } }


    context "when the retry is successful" do
      it "creates a new payment_attempt with status success" do
        expect { service_call }.to change { invoice.payment_attempts.count }.by(1)
        expect(invoice.payment_attempts.last.status).to eq("success")
      end

      it "returns a success result with invoice and payment_attempt" do
        expect(service_call).to be_success
        expect(service_call.data[:invoice]).to eq(invoice)
        expect(service_call.data[:payment_attempt]).to eq(invoice.payment_attempts.last)
      end
    end

    context "when the retry processing fails" do
      before do
        allow(Billings::ProcessPaymentAttemptService).to receive(:call).and_return(ApplicationService::Result.new(false))
      end

      it "creates a new payment_attempt with status processing" do
        expect { service_call }.to change { invoice.payment_attempts.count }.by(1)
      end

      it "returns a failure result with proper error message" do
        expect(service_call).to be_failure
        expect(service_call.data[:error]).to eq("Failed to retry payment attempt")
      end
    end

    context "when an exception is raised" do
      before do
        allow(Billings::ProcessPaymentAttemptService).to receive(:call).and_raise(StandardError, "Erro inesperado")
      end

      it "returns a failure result with exception message" do
        expect(service_call).to be_failure
        expect(service_call.data[:error]).to eq("Erro inesperado")
      end
    end
  end
end
