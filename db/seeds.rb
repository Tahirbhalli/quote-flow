# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Create sample quote data for testing the Quote Flow system

quote = Quote.find_or_create_by(customer_email: "john@example.com") do |q|
  q.customer_name = "John Smith"
  q.customer_phone = "555-0123"
  q.material_description = "Structural Steel Beams - Grade A"
  q.quantity = 50
  q.unit = "Metric Tons"
  q.delivery_location = "San Francisco, CA"
end

if quote.quote_responses.empty?
  QuoteResponse.create!(
    quote: quote,
    supplier_name: "Steel Supplier Inc",
    supplier_email: "sales@steelsupplier.com",
    price: 850.00,
    delivery_days: 14,
    contact_info: "555-1234, 123 Industrial Way",
    notes: "Standard delivery in 2 weeks"
  )

  QuoteResponse.create!(
    quote: quote,
    supplier_name: "Premium Steel Co",
    supplier_email: "contact@premiumsteel.com",
    price: 750.00,
    delivery_days: 5,
    contact_info: "555-5678, 456 Commerce St",
    notes: "Fast delivery available, 5 business days"
  )

  QuoteResponse.create!(
    quote: quote,
    supplier_name: "Budget Materials Ltd",
    supplier_email: "quotes@budgetmaterials.com",
    price: 920.00,
    delivery_days: 21,
    contact_info: "555-9999, 789 Economy Blvd",
    notes: "Cash discount available"
  )

  puts "Created quote ##{quote.id} with #{quote.quote_responses.count} supplier responses"
  puts "Best price: $#{quote.best_quote.price} from #{quote.best_quote.supplier_name}"
else
  puts "Quote ##{quote.id} already has responses"
end

