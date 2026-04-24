require "rails_helper"

RSpec.describe QuoteResponse, type: :model do
  describe "validations" do
    it "is valid with the required attributes" do
      expect(build(:quote_response)).to be_valid
    end

    it "belongs to a quote" do
      response = build(:quote_response, quote: nil)

      expect(response).not_to be_valid
      expect(response.errors[:quote]).to include("must exist")
    end

    it "validates the supplier email format" do
      response = build(:quote_response, supplier_email: "invalid")

      expect(response).not_to be_valid
      expect(response.errors[:supplier_email]).to include("is invalid")
    end

    it "requires price to be greater than zero" do
      response = build(:quote_response, price: 0)

      expect(response).not_to be_valid
      expect(response.errors[:price]).to include("must be greater than 0")
    end

    it "requires delivery_days to be within the allowed range" do
      response = build(:quote_response, delivery_days: 366)

      expect(response).not_to be_valid
      expect(response.errors[:delivery_days]).to include("must be less than or equal to 365")
    end
  end

  describe "scopes" do
    it "orders responses by price when using by_price" do
      quote = create(:quote)
      slow_cheapest = create(
        :quote_response,
        quote: quote,
        supplier_name: "Budget Metals",
        supplier_email: "budget@example.com",
        price: 90,
        delivery_days: 7
      )
      tie_breaker = create(
        :quote_response,
        quote: quote,
        supplier_name: "Faster Budget",
        supplier_email: "faster@example.com",
        price: 90,
        delivery_days: 2
      )
      expensive = create(
        :quote_response,
        quote: quote,
        supplier_name: "Premium Metals",
        supplier_email: "premium@example.com",
        price: 150,
        delivery_days: 1
      )

      expect(described_class.by_price).to eq([tie_breaker, slow_cheapest, expensive])
    end

    it "orders responses by delivery time when using sorted('delivery_time')" do
      quote = create(:quote)
      slower = create(
        :quote_response,
        quote: quote,
        supplier_name: "Steady Supply",
        supplier_email: "steady@example.com",
        price: 100,
        delivery_days: 5
      )
      fastest = create(
        :quote_response,
        quote: quote,
        supplier_name: "Rapid Supply",
        supplier_email: "rapid@example.com",
        price: 120,
        delivery_days: 2
      )

      expect(described_class.sorted("delivery_time")).to eq([fastest, slower])
    end

    it "falls back to price sorting for unknown sort values" do
      quote = create(:quote)
      expensive = create(
        :quote_response,
        quote: quote,
        supplier_name: "Premium Metals",
        supplier_email: "premium@example.com",
        price: 200,
        delivery_days: 1
      )
      cheapest = create(
        :quote_response,
        quote: quote,
        supplier_name: "Budget Metals",
        supplier_email: "budget@example.com",
        price: 80,
        delivery_days: 8
      )

      expect(described_class.sorted("something-else")).to eq([cheapest, expensive])
    end
  end
end
