require 'rails_helper'

RSpec.describe GenerateBillingJob, type: :job do
  describe "#perform" do
    let(:today_day) { Date.today.day }
    let(:customer) { create(:customer, due_day: today_day) }

    let(:invoice) { build(:invoice, due_date: 1.month.ago, customer: customer) }
    let(:payment_attempt) { build_stubbed(:payment_attempt, id: 123) }

    before do
      create(:invoice, due_date: 1.month.ago, customer: customer)
      allow(Billings::GenerateInvoiceForCustomerService).to receive(:call).and_return(result)
      allow(ProcessPaymentAttemptJob).to receive(:perform_async)
    end

    context "when invoice is generated successfully" do
      let(:result) { ApplicationService::Result.new(true, { invoice: invoice, payment_attempt: payment_attempt }) }

      it "calls the invoice generation service for each customer" do
        expect(Billings::GenerateInvoiceForCustomerService).to receive(:call).with(customer: customer)
        described_class.new.perform
      end

      it "enqueues ProcessPaymentAttemptJob with correct payment_attempt id" do
        described_class.new.perform
        expect(ProcessPaymentAttemptJob).to have_received(:perform_async).with(payment_attempt.id)
      end
    end

    context "when invoice generation fails" do
      let(:result) { ApplicationService::Result.new(false, { error: "Erro ao gerar" }) }

      it "logs the error and does not enqueue the job" do
        expect(Rails.logger).to receive(:error).with("Erro ao gerar fatura para #{customer.id}: Erro ao gerar")
        described_class.new.perform
        expect(ProcessPaymentAttemptJob).not_to have_received(:perform_async)
      end
    end

    context "when due_date is already today (should be ignored)" do
      before do
        create(:invoice, due_date: Date.current, customer: customer)
      end

      let(:result) { ApplicationService::Result.new(true, { invoice: invoice, payment_attempt: payment_attempt }) }

      it "does not process customer with invoice due today" do
        expect(Billings::GenerateInvoiceForCustomerService).not_to receive(:call)
        described_class.new.perform
      end
    end
  end
end
