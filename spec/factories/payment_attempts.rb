FactoryBot.define do
  factory :payment_attempt do
    invoice
    status { :processing }
    payment_method { ['BankSlipPayment', 'CreditCardPayment'].sample }
    attempted_at { Time.current }
  end
end
