require 'rails_helper'

RSpec.describe PaymentAttempt, type: :model do
  describe 'associations' do
    it { is_expected.to belong_to(:invoice) }
  end

  describe 'validations' do
    it { is_expected.to validate_presence_of(:status) }
    it { is_expected.to validate_presence_of(:payment_method) }
  end

  describe 'enums' do
    it 'defines expected statuses' do
      expect(described_class.statuses.keys).to include('processing', 'success', 'failed')
    end
  end
end
