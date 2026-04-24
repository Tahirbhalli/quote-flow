require "rails_helper"

RSpec.describe "Quotes", type: :request do
  describe "GET /quotes/new" do
    it "renders the new quote form" do
      get new_quote_path

      expect(response).to have_http_status(:ok)
      expect(response.body).to include("Request a Quote")
      expect(response.body).to include("quote[customer_name]")
    end
  end

  describe "POST /quotes" do
    let(:valid_params) do
      {
        quote: attributes_for(:quote)
      }
    end

    it "creates a quote and redirects to the show page" do
      expect do
        post quotes_path, params: valid_params
      end.to change(Quote, :count).by(1)

      created_quote = Quote.order(:id).last

      expect(response).to redirect_to(quote_path(created_quote))
      follow_redirect!
      expect(response.body).to include("Quote request created successfully")
      expect(response.body).to include("Steel Beams")
    end

    it "re-renders the form with validation errors for invalid input" do
      post quotes_path, params: {
        quote: valid_params[:quote].merge(customer_name: "", customer_email: "bad-email", quantity: 0)
      }

      expect(response).to have_http_status(:unprocessable_content)
      expect(response.body).to include("prevented this quote from being saved")
      expect(response.body).to include("bad-email")
      expect(response.body).to include("Steel Beams")
    end
  end
end
