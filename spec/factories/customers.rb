FactoryBot.define do
  factory :customer do
    name { Faker::Name.name }
    payment_method_type { ["BankSlipPayment", "CreditCardPayment", "PixPaymnent"].sample }
    due_day { rand(1..31) }
  end
end
