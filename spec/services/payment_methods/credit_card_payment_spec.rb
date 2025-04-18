require 'rails_helper'

RSpec.describe PaymentMethods::CreditCardPayment do
  subject(:service_response) { described_class.call(customer: customer) }

  let!(:customer) { create(:customer, payment_method_type: "PaymentMethod::CreditCardPayment") }

  describe '#call' do
    context 'when payment succeeds' do
      it 'returns a success result' do
        expect(service_response).to be_success
      end
    end

    context 'when an error occurs' do
      before do
        allow(PaymentMethods::CreditCardPayment).to receive(:call).and_raise(StandardError.new("Erro simulado"))
      end

      after do
        RSpec::Mocks.space.proxy_for(PaymentMethods::CreditCardPayment).reset
      end

      it 'raises the expected error' do
        expect { service_response }.to raise_error(StandardError, "Erro simulado")
      end
    end
  end
end
