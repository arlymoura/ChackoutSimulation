require 'rails_helper'

RSpec.describe PaymentMethodLoader do
  describe '.available_methods' do
    it 'returns all classes that inherit from BasePaymentMethod' do
      expect(described_class.available_methods).to include(PaymentMethods::BankSlipPayment)
      expect(described_class.available_methods).to include(PaymentMethods::CreditCardPayment)
    end
  end

  describe '.available_methods_by_customer' do
    let(:payment_method_loader) { described_class.available_methods_by_customer(customer) }
    let(:customer) { create(:customer) }

    it 'returns instantiated payment method objects with customer' do
      expect(payment_method_loader.map(&:identifier)).to eq(["CreditCardPayment", "BankSlipPayment"])
      expect(payment_method_loader.map(&:name)).to eq(["Cartão de Crédito", "Boleto Bancário"])
    end
  end

  describe '.available_methods_for_select' do
    subject(:payment_method_loader) { described_class.available_methods_for_select(customer) }
    let(:customer) { create(:customer) }

    it 'returns a list of [name, identifier] for select options' do
      expect(payment_method_loader).to eq([["Cartão de Crédito", "CreditCardPayment"], ["Boleto Bancário", "BankSlipPayment"]])
    end
  end
end
