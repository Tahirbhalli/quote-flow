FactoryBot.define do
  factory :quote do
    sequence(:customer_name) { |n| "Buyer #{n}" }
    sequence(:customer_email) { |n| "buyer#{n}@example.com" }
    sequence(:customer_phone) { |n| "555-01#{n.to_s.rjust(3, '0')}" }
    material_description { "Steel Beams" }
    quantity { 25 }
    unit { "tons" }
    delivery_location { "London" }
    share_contact_info { true }

    trait :private_contact do
      share_contact_info { false }
    end
  end
end
