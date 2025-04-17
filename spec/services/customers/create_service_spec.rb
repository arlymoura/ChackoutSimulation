require 'rails_helper'

RSpec.describe Customers::CreateService, type: :service do
  subject(:service_response) { described_class.call(params) }
  let(:params) { {}}

  describe '.call' do
    context 'when the params are valid' do
      let(:params) do
        {
          name: Faker::Name.name,
          payment_method_type: "PaymentMethod::PixPayment",
          due_day: 10
        }
      end

      it 'creates a new customer' do
        expect { service_response }.to change(Customer, :count).by(1)
      end

      it 'returns a success result' do
        expect(service_response).to be_success
      end

      it 'returns the created customer in the data' do
        expect(service_response.data[:customer]).to be_a(Customer)
      end

      it 'sets the correct name for the customer' do
        expect(service_response.data[:customer].name).to eq(params[:name])
      end

      it 'sets the correct payment method type for the customer' do
        expect(service_response.data[:customer].payment_method_type).to eq(params[:payment_method_type])
      end

      it 'sets the correct due day for the customer' do
        expect(service_response.data[:customer].due_day).to eq(params[:due_day])
      end
    end

    context 'when the params are invalid' do
      let(:valid_params) do
        {
          name: Faker::Name.name,
          payment_method_type: "PaymentMethod::PixPayment",
          due_day: 10
        }
      end

      context 'when the name is blank' do
        let(:params) { valid_params.merge(name: "") }

        it 'returns a failure result' do
          expect(service_response).to be_failure
        end

        it 'includes the "Name can\'t be blank" error' do
          expect(service_response.data[:errors]).to include("Name can't be blank")
        end

        it 'does not create a new customer' do
          expect { service_response }.not_to change(Customer, :count)
        end
      end

      context 'when the payment_method_type is blank' do
        let(:params) { valid_params.merge(payment_method_type: "") }

        it 'returns a failure result' do
          expect(service_response).to be_failure
        end

        it 'includes the "Payment method type can\'t be blank" error' do
          expect(service_response.data[:errors]).to include("Payment method type can't be blank")
        end

        it 'does not create a new customer' do
          expect { service_response }.not_to change(Customer, :count)
        end
      end

      context 'when the due_day is less than 1' do
        let(:params) { valid_params.merge(due_day: 0) }

        it 'returns a failure result' do
          expect(service_response).to be_failure
        end

        it 'includes the "Due day must be greater than or equal to 1" error' do
          expect(service_response.data[:errors]).to include("Due day must be greater than or equal to 1")
        end

        it 'does not create a new customer' do
          expect { service_response }.not_to change(Customer, :count)
        end
      end

      context 'when the due_day is greater than 31' do
        let(:params) { valid_params.merge(due_day: 32) }

        it 'returns a failure result' do
          expect(service_response).to be_failure
        end

        it 'includes the "Due day must be less than or equal to 31" error' do
          expect(service_response.data[:errors]).to include("Due day must be less than or equal to 31")
        end

        it 'does not create a new customer' do
          expect { service_response }.not_to change(Customer, :count)
        end
      end
    end
  end
end
