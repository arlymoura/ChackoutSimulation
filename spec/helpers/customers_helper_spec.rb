require 'rails_helper'

RSpec.describe CustomersHelper, type: :helper do
  describe "#human_payment_method" do
    it "returns 'Boleto Bancário' for BankSlipPayment" do
      expect(helper.human_payment_method("PaymentMethod::BankSlipPayment")).to eq("Boleto Bancário")
    end

    it "returns 'Cartão de Crédito' for CreditCardPayment" do
      expect(helper.human_payment_method("PaymentMethod::CreditCardPayment")).to eq("Cartão de Crédito")
    end

    it "returns 'PIX' para PixPayment" do
      expect(helper.human_payment_method("PaymentMethod::PixPayment")).to eq("PIX")
    end

    it "returns formatted name even if it is not in the mapping" do
      expect(helper.human_payment_method("PaymentMethod::BitcoinPayment")).to eq("Bitcoin")
    end
  end
end
