require 'rails_helper'

RSpec.describe Customer, type: :model do
  subject { build(:customer) }

  describe 'associations' do
    it { should have_many(:invoices).dependent(:destroy) }
    it { should have_many(:payment_attempts).through(:invoices) }
  end

  it { should validate_presence_of(:name) }
  it { should validate_presence_of(:payment_method_type) }
  it { should validate_presence_of(:due_day) }
  it { should validate_numericality_of(:due_day).only_integer.is_greater_than_or_equal_to(1).is_less_than_or_equal_to(31) }
end
