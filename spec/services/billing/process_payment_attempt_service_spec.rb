require "rails_helper"

RSpec.describe Billings::ProcessPaymentAttemptService, type: :service do
  subject(:service_call) { described_class.call(**params) }
  let(:params) { {} }

  describe "#call" do
    let(:payment_method_type) { "BankSlipPayment" }
    let(:customer) { create(:customer, payment_method_type: payment_method_type) }
    let(:invoice) { create(:invoice, customer: customer, paid: false) }
    let(:payment_attempt) { create(:payment_attempt, invoice: invoice, status: :processing) }
    let(:params) { { payment_attempt: payment_attempt } }

    context "when payment method is valid and succeeds" do
      it "marks the payment_attempt as success" do
        expect { service_call }.to change { payment_attempt.reload.status }.from("processing").to("success")
      end

      it "marks the invoice as paid" do
        expect { service_call }.to change { invoice.reload.paid }.from(false).to(true)
      end

      it "returns a success result" do
        expect(service_call).to be_success
      end
    end

    context "when payment method is valid but fails" do
      before do
        allow(PaymentMethodLoader).to receive(:find_payment_method_by_customer)
          .with(customer)
          .and_return(PaymentMethods::BankSlipPayment)

        allow(PaymentMethods::BankSlipPayment).to receive(:call).and_return(ApplicationService::Result.new(false))
      end

      it "marks the payment_attempt as failed" do
        expect { service_call }.to change { payment_attempt.reload.status }.from("processing").to("failed")
      end

      it "sets the error_message on the payment_attempt" do
        service_call
        expect(payment_attempt.reload.error_message).to eq("Erro ao processar pagamento")
      end

      it "marks the invoice as failed" do
        expect { service_call }.not_to change { invoice.reload.paid }
      end

      it "returns a failure result" do
        expect(service_call).to be_failure
      end
    end

    context "when payment method is not found" do
      let(:payment_method_type) { "NonExistentPaymentMethod" }

      it "marks the payment_attempt as failed" do
        expect { service_call }.to change { payment_attempt.reload.status }.from("processing").to("failed")
      end

      it "sets the appropriate error message" do
        service_call
        expect(payment_attempt.reload.error_message).to eq("Método de pagamento não encontrado")
      end

      it "marks the invoice as failed" do
        expect { service_call }.not_to change { invoice.reload.paid }
      end

      it "returns a failure result" do
        result = service_call
        expect(result).to be_failure
      end
    end

    context "when an exception is raised during processing" do
      before do
        allow(PaymentMethodLoader).to receive(:find_payment_method_by_customer)
          .with(customer)
          .and_return(PaymentMethods::BankSlipPayment)

        allow(PaymentMethods::BankSlipPayment).to receive(:call).and_raise(StandardError, "Falha inesperada")
      end

      it "marks the payment_attempt as failed with exception message" do
        expect(service_call).to be_failure
        expect(payment_attempt.reload.status).to eq("failed")
        expect(payment_attempt.reload.error_message).to eq("Falha inesperada")
      end

      it "marks the invoice as failed" do
        expect { service_call }.not_to change { invoice.reload.paid }
      end

      it "returns a failure result" do
        expect(service_call).to be_failure
        expect(service_call.data[:error]).to eq("Falha inesperada")
      end
    end
  end
end
