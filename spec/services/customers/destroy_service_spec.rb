require 'rails_helper'

RSpec.describe Customers::DestroyService, type: :service do
  subject(:service_response) { described_class.call(customer) }
  let!(:customer) { create(:customer) }

  describe '.call' do
    context 'when the customer is valid and can be destroyed' do
      it 'returns a success result' do
        expect(service_response).to be_success
      end

      it 'removes the customer from the database' do
        expect { service_response }.to change(Customer, :count).by(-1)
        expect(Customer.exists?(customer.id)).to be_falsey
      end

      it 'sets the destroyed customer in the result data' do
        expect(service_response.data[:customer]).to eq(customer)
      end
    end

    context 'when the customer cannot be destroyed due to internal errors' do
      before do
        allow(customer).to receive(:destroy).and_return(false)
        allow(customer).to receive_message_chain(:errors, :full_messages).and_return(["Erro interno ao remover o cliente."])
      end

      after do
        RSpec::Mocks.space.proxy_for(customer).reset
      end

      it 'returns a failure result' do
        expect(service_response).to be_failure
      end

      it 'includes the error messages in the result data' do
        expect(service_response.data[:errors]).to include("Erro interno ao remover o cliente.")
      end

      it 'does not remove the customer from the database' do
        expect { service_response }.not_to change(Customer, :count)
        expect(Customer.exists?(customer.id)).to be_truthy
      end

      it 'does not set a customer in the success data' do
        expect(service_response.data[:customer]).to be_nil
      end
    end
  end
end
