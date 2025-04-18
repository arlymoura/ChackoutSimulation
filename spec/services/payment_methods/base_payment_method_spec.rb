require 'rails_helper'

RSpec.describe PaymentMethods::BasePaymentMethod do
  let(:dummy_class) do
    Class.new(described_class)
  end

  before do
    stub_const("PaymentMethods::DummyPaymentMethod", dummy_class)
  end

  let(:service) { PaymentMethods::DummyPaymentMethod.new }

  describe '#identifier' do
    it 'returns the class name without namespace' do
      expect(service.identifier).to eq('DummyPaymentMethod')
    end
  end

  describe '#name' do
    before do
      allow(service).to receive(:human_payment_method).with('DummyPaymentMethod').and_return('Método Teste')
    end

    it 'calls human_payment_method with identifier and returns result' do
      expect(service.name).to eq('Método Teste')
    end
  end
end
