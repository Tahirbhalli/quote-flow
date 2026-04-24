FactoryBot.define do
  factory :quote_response do
    association :quote
    sequence(:supplier_name) { |n| "Supplier #{n}" }
    sequence(:supplier_email) { |n| "supplier#{n}@example.com" }
    price { 125.50 }
    delivery_days { 3 }
    contact_info { "0207 000 0000" }
    notes { "Ready to ship" }

    trait :fast_delivery do
      delivery_days { 2 }
    end
  end
end
