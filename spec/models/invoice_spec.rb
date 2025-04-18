require 'rails_helper'

RSpec.describe Invoice, type: :model do
  describe 'associations' do
    it { is_expected.to belong_to(:customer) }
    it { is_expected.to have_many(:payment_attempts).dependent(:destroy) }
  end

  describe 'validations' do
    it { is_expected.to validate_presence_of(:due_date) }
  end

  describe '#paid?' do
    context 'when invoice is marked as paid' do
      let(:invoice) { build(:invoice, paid: true) }

      it 'returns true' do
        expect(invoice.paid?).to be true
      end
    end

    context 'when invoice is not marked as paid' do
      let(:invoice) { build(:invoice, paid: false) }

      it 'returns false' do
        expect(invoice.paid?).to be false
      end
    end
  end
end
