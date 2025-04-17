require 'rails_helper'

RSpec.describe PaymentMethods::BasePaymentMethod do
  class DummyPaymentMethod < described_class; end

  let(:service) { DummyPaymentMethod.new }

  describe '#identifier' do
    it 'returns the class name without namespace' do
      expect(service.identifier).to eq('DummyPaymentMethod')
    end
  end

  describe '#name' do
    it 'calls human_payment_method with identifier and returns result' do
      allow(service).to receive(:human_payment_method).with('DummyPaymentMethod').and_return('Método Teste')

      expect(service.name).to eq('Método Teste')
    end
  end
end
