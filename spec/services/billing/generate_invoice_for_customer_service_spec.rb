require "rails_helper"

RSpec.describe Billings::GenerateInvoiceForCustomerService do
  subject(:service_response) { described_class.call(customer: customer) }

  let(:customer) { create(:customer) }

  describe "#call" do
    context "when no invoice exists for the current month" do
      it "creates an invoice and a payment attempt" do
        expect(service_response).to be_success
        expect(service_response.data[:invoice]).to be_persisted
        expect(service_response.data[:invoice].payment_attempts.count).to eq(1)
        expect(service_response.data[:invoice].customer).to eq(customer)
      end
    end

    context "when an invoice already exists for the current month" do
      before do
        create(:invoice, customer: customer, due_date: Date.current.end_of_day)
      end

      it "does not create a new invoice" do
        expect(service_response).to be_failure
        expect(service_response.data[:error]).to eq("Invoice already exists for this month")
      end
    end

    context "when something goes wrong" do
      before do
        allow_any_instance_of(Customer).to receive(:invoices).and_raise(StandardError, "Boom")
      end

      after do
        RSpec::Mocks.space.proxy_for(Customer).reset
      end

      it "returns a failure with the error message" do
        expect(service_response).to be_failure
        expect(service_response.data[:error]).to eq("Boom")
      end
    end
  end
end
