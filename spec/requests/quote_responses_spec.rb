require "rails_helper"

RSpec.describe "QuoteResponses", type: :request do
  let!(:quote) { create(:quote) }

  let(:valid_params) do
    {
      sort_by: "price",
      quote_response: attributes_for(
        :quote_response,
        supplier_name: "Acme Supply",
        supplier_email: "sales@acme.example"
      )
    }
  end

  describe "POST /quotes/:quote_id/quote_responses" do
    it "creates a quote response and redirects for html requests" do
      expect do
        post quote_quote_responses_path(quote), params: valid_params
      end.to change(QuoteResponse, :count).by(1)

      expect(response).to redirect_to(quote_path(quote, sort_by: "price"))
      follow_redirect!
      expect(response.body).to include("Quote response submitted successfully!")
      expect(response.body).to include("Acme Supply")
    end

    it "returns turbo stream updates for a successful turbo request" do
      expect do
        post quote_quote_responses_path(quote),
          params: valid_params,
          headers: { "ACCEPT" => Mime[:turbo_stream].to_s }
      end.to change(QuoteResponse, :count).by(1)

      expect(response).to have_http_status(:ok)
      expect(response.media_type).to eq(Mime[:turbo_stream].to_s)
      expect(response.body).to include('target="flash"')
      expect(response.body).to include('target="quote_responses"')
      expect(response.body).to include("Quote response submitted successfully!")
    end

    it "re-renders the form with errors for invalid turbo input" do
      post quote_quote_responses_path(quote),
        params: {
          sort_by: "price",
          quote_response: valid_params[:quote_response].merge(
            supplier_name: "",
            supplier_email: "invalid",
            price: 0,
            delivery_days: 0,
            contact_info: ""
          )
        },
        headers: { "ACCEPT" => Mime[:turbo_stream].to_s }

      expect(response).to have_http_status(:unprocessable_content)
      expect(response.media_type).to eq(Mime[:turbo_stream].to_s)
      expect(response.body).to include('target="quote_response_form"')
      expect(response.body).to include("Please correct the errors below.")
      expect(response.body).to include("Supplier email is invalid")
    end
  end
end
