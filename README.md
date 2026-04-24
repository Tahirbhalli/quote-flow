# Quote Flow

Quote Flow is a small Rails 8 application for collecting material quote requests from customers and supplier responses from vendors.

## What I Built

- A customer quote request flow with a model-backed Rails form for:
  - customer contact details
  - material description
  - quantity and unit
  - delivery location
  - an option to hide contact details from suppliers
- A quote index page that lists all quote requests and shows the current best price when responses exist.
- A quote detail page where suppliers can:
  - review the request
  - see whether customer contact details are shared
  - submit a quote response directly on the page
- A supplier response flow with:
  - nested Rails routes
  - Active Record validations
  - Turbo-powered updates for the response list, form rerendering, and flash messages
- Bid sorting and summary behavior:
  - default best-price ordering
  - optional fastest-delivery ordering
  - best offer highlighting
- Automated test coverage in both:
  - Minitest integration tests
  - RSpec model, request, and end-to-end system specs

## What I'd Improve With More Time

- Add authentication and authorization so customers and suppliers have proper accounts and permissions.
- Add email notifications when:
  - a quote is created
  - a supplier submits a response
  - a customer receives a new best offer
- Introduce a proper quote lifecycle with statuses like `open`, `reviewing`, `awarded`, and `closed`.

## Assumptions I Made

- A quote represents a single material request rather than a cart of multiple line items.
- A supplier response represents a single bid with one price and one delivery estimate.
- “Best quote” means the lowest price, not a weighted decision using delivery speed or other factors.
- No authentication was required for this version, so quote creation and supplier response submission are public flows.
- When `share_contact_info` is unchecked, suppliers can still submit bids, but they should not see direct customer contact details.
- Currency, taxes, shipping breakdowns, and commercial terms are out of scope for this version.
- Email, chat, and negotiation workflows are future enhancements rather than part of the MVP.

## Setup

```bash
bundle install
bin/rails db:migrate
bin/rails db:seed
bin/rails server
```

Open `http://localhost:3000`.

## Tests

```bash
bin/rails test
bundle exec rspec
```
