quote = Quote.create!(
  customer_name: "John Smith",
  customer_email: "john@example.com",
  customer_phone: "555-0123",
  material_description: "Structural Steel Beams - Grade A",
  quantity: 50,
  unit: "Metric Tons",
  delivery_location: "San Francisco, CA"
)

QuoteResponse.create!(
  quote: quote,
  supplier_name: "Steel Supplier Inc",
  supplier_email: "sales@steelsupplier.com",
  price: 850.00,
  contact_info: "555-1234, 123 Industrial Way",
  notes: "Standard delivery in 2 weeks"
)

QuoteResponse.create!(
  quote: quote,
  supplier_name: "Premium Steel Co",
  supplier_email: "contact@premiumsteel.com",
  price: 750.00,
  contact_info: "555-5678, 456 Commerce St",
  notes: "Fast delivery available, 5 business days"
)

QuoteResponse.create!(
  quote: quote,
  supplier_name: "Budget Materials Ltd",
  supplier_email: "quotes@budgetmaterials.com",
  price: 920.00,
  contact_info: "555-9999, 789 Economy Blvd",
  notes: "Cash discount available"
)

puts "Created quote ##{quote.id} with #{quote.quote_responses.count} responses"
puts "Best price: $#{quote.best_quote.price} from #{quote.best_quote.supplier_name}"
