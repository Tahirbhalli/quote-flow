# Quote Flow - Materials Market Quote Management System

A Rails application for managing quote requests and supplier responses in the heavy materials industry.

## Overview

Quote Flow implements a simple but functional quote request system:

1. **Customers** submit quote requests with material details, quantity, delivery location
2. **Suppliers** browse quote requests and submit pricing responses
3. **The system** clearly surfaces all options with the best price highlighted

## Architecture

### Data Model

**Quote** - Represents a customer's request for material pricing
- customer_name, customer_email, customer_phone (customer contact info)
- material_description (what they're looking for)
- quantity (how much they need)
- unit (measurement unit - tons, sheets, etc.)
- delivery_location (where it needs to go)

**QuoteResponse** - Represents a supplier's bid on a quote
- supplier_name, supplier_email (supplier details)
- price (their bid price)
- contact_info (how to reach them)
- notes (delivery timeline, conditions, etc.)

### Key Features

✅ RESTful routes for quotes and responses
✅ Input validation on both models
✅ Best price calculation and highlighting
✅ Clean, responsive Tailwind UI
✅ Quote index shows all requests and best price at a glance
✅ Quote detail view displays all bids sorted by price
✅ Inline supplier response form for easy bidding

## Getting Started

### Setup
```bash
bundle install
bin/rails db:migrate
bin/rails db:seed  # Load sample data
bin/rails server
```

### Usage
- Navigate to `http://localhost:3000`
- Click "New Quote Request" to create a customer request
- View quote details and see all supplier responses
- Submit a bid using the supplier form at the bottom

## Design Decisions

1. **Simple, focused scope** - Only the core flow, no complex features
2. **Rails conventions** - Used generators, standard patterns, ActiveRecord validations
3. **Single material per quote** - Simplified for MVP (could be extended for multi-line items)
4. **No authentication** - Not needed for this assessment; any improvements noted for production
5. **Tailwind CSS** - CDN-loaded for quick styling without build complexity
6. **Price sorting** - Automatic on display; `best_quote` method for clean logic

## Future Enhancements

- Authentication/authorization for customers and suppliers
- Quote expiration/status workflow
- Email notifications when quotes expire or new bids arrive
- Export quotes to PDF
- Filter/search by material type
- Supplier ratings and history
- Bulk quote operations

## Project Structure

```
app/
  controllers/
    quotes_controller.rb          # Quote CRUD + display
    quote_responses_controller.rb # Supplier bid submissions
  models/
    quote.rb                      # Quote with validations & associations
    quote_response.rb             # Supplier response with validations
  views/
    quotes/
      index.html.erb             # List all quotes
      new.html.erb               # Create new quote form
      show.html.erb              # View quote detail + submit bid form
db/
  migrate/                        # Database migrations
  seeds.rb                        # Sample data
```

## Technical Stack

- **Rails 8.1** - Web framework
- **SQLite** - Database (development)
- **Tailwind CSS** - Styling
- **Rails form helpers** - Form building
- **ActiveRecord** - ORM with validations

---

Built for Materials Market to model a basic but functional heavy materials quote request flow.
