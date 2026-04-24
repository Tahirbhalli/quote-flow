require "rails_helper"

RSpec.describe Quote, type: :model do
  describe "validations" do
    it "is valid with the required attributes" do
      expect(build(:quote)).to be_valid
    end

    it "requires the key customer and quote fields" do
      quote = build(
        :quote,
        customer_name: nil,
        customer_email: nil,
        customer_phone: nil,
        material_description: nil,
        quantity: nil,
        unit: nil,
        delivery_location: nil
      )

      expect(quote).not_to be_valid
      expect(quote.errors[:customer_name]).to include("can't be blank")
      expect(quote.errors[:material_description]).to include("can't be blank")
      expect(quote.errors[:delivery_location]).to include("can't be blank")
    end

    it "validates the email format" do
      quote = build(:quote, customer_email: "not-an-email")

      expect(quote).not_to be_valid
      expect(quote.errors[:customer_email]).to include("is invalid")
    end

    it "requires quantity to be a positive integer" do
      quote = build(:quote, quantity: 0)

      expect(quote).not_to be_valid
      expect(quote.errors[:quantity]).to include("must be greater than 0")
    end
  end

  describe "#best_quote" do
    it "returns the lowest priced response" do
      quote = create(:quote)

      expensive = create(
        :quote_response,
        quote: quote,
        supplier_name: "Premium Steel",
        supplier_email: "premium@example.com",
        price: 180,
        delivery_days: 5
      )
      cheapest = create(
        :quote_response,
        quote: quote,
        supplier_name: "Acme Supply",
        supplier_email: "acme@example.com",
        price: 125,
        delivery_days: 3
      )

      expect(quote.best_quote).to eq(cheapest)
      expect(quote.best_quote).not_to eq(expensive)
    end

    it "uses the loaded association when responses are preloaded" do
      quote = create(:quote)

      create(
        :quote_response,
        quote: quote,
        supplier_name: "First Supplier",
        supplier_email: "first@example.com",
        price: 140,
        delivery_days: 4
      )
      cheapest = create(
        :quote_response,
        quote: quote,
        supplier_name: "Best Supplier",
        supplier_email: "best@example.com",
        price: 120,
        delivery_days: 6
      )

      loaded_quote = described_class.includes(:quote_responses).find(quote.id)

      expect(loaded_quote.quote_responses).to be_loaded
      expect(loaded_quote.best_quote).to eq(cheapest)
    end
  end
end
