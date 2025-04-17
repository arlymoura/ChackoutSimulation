require 'rails_helper'

RSpec.describe Customers::UpdateService, type: :service do
  subject(:service_response) { described_class.call(customer, params) }
  let(:customer) { create(:customer) }

  describe '.call' do
    context 'when the params are valid' do
      let(:params) { { name: 'Updated Name' } }

      it 'returns a success result' do
        expect(service_response).to be_success
      end

      it 'updates the customer attributes' do
        expect(service_response.data[:customer].reload.name).to eq('Updated Name')
      end

      it 'returns the updated customer in the data' do
        expect(service_response.data[:customer]).to eq(customer.reload)
      end
    end

    context 'when the params are invalid' do
      let(:params) { { name: "" } }

      it 'returns a failure result' do
        expect(service_response).to be_failure
      end

      it 'includes the error messages in the data' do
        expect(service_response.data[:errors]).to include("Name can't be blank")
      end

      it 'does not update the customer' do
        original_name = customer.name
        service_response
        expect(customer.reload.name).to eq(original_name)
      end
    end

    context 'when updating other valid attributes' do
      let(:params) { { payment_method_type: 'PaymentMethod::CreditCard' } }

      it 'successfully updates the specified attribute' do
        service_response
        expect(customer.reload.payment_method_type).to eq('PaymentMethod::CreditCard')
      end

      it 'returns a success result' do
        expect(service_response).to be_success
      end
    end

    context 'when updating with a mix of valid and invalid attributes' do
      let(:params) { { name: '', due_day: 15 } }

      it 'returns a failure result' do
        expect(service_response).to be_failure
      end

      it 'includes errors for the invalid attributes' do
        expect(service_response.data[:errors]).to include("Name can't be blank")
      end

      it 'does not update the valid attributes' do
        original_due_day = customer.due_day
        service_response
        expect(customer.reload.due_day).to eq(original_due_day)
      end
    end
  end
end
