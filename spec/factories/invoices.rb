FactoryBot.define do
  factory :invoice do
    customer
    due_date { Faker::Date.forward(days: rand(1..31)) }
    paid { false }
  end
end
