require "test_helper"

class QuoteResponsesFlowTest < ActionDispatch::IntegrationTest
  setup do
    @quote = Quote.create!(
      customer_name: "Jane Buyer",
      customer_email: "jane@example.com",
      customer_phone: "555-0100",
      material_description: "Steel Beams",
      quantity: 25,
      unit: "tons",
      delivery_location: "London",
      share_contact_info: true
    )
  end

  test "show page always renders the quote responses container" do
    get quote_path(@quote)

    assert_response :success
    assert_select "#quote_responses", 1
    assert_select "#quote_responses", text: /No supplier bids yet/
  end

  test "turbo create updates the quote responses section and flash" do
    assert_difference("QuoteResponse.count", 1) do
      post quote_quote_responses_path(@quote),
        params: {
          sort_by: "price",
          quote_response: {
            supplier_name: "Acme Supply",
            supplier_email: "sales@acme.example",
            price: 125.50,
            delivery_days: 3,
            contact_info: "0207 000 0000",
            notes: "Ready to ship"
          }
        },
        headers: { "Accept" => Mime[:turbo_stream].to_s }
    end

    assert_response :success
    assert_equal Mime[:turbo_stream].to_s, response.media_type
    assert_includes response.body, 'target="flash"'
    assert_includes response.body, "Quote response submitted successfully!"
    assert_includes response.body, 'target="quote_responses"'
    assert_includes response.body, "Supplier Bids"
    assert_includes response.body, "Acme Supply"
  end

  test "invalid turbo create re-renders the form with validation errors" do
    assert_no_difference("QuoteResponse.count") do
      post quote_quote_responses_path(@quote),
        params: {
          sort_by: "price",
          quote_response: {
            supplier_name: "",
            supplier_email: "not-an-email",
            price: 0,
            delivery_days: 0,
            contact_info: ""
          }
        },
        headers: { "Accept" => Mime[:turbo_stream].to_s }
    end

    assert_response :unprocessable_entity
    assert_includes response.body, 'target="quote_response_form"'
    assert_includes response.body, "prevented this quote response from being saved"
    assert_includes response.body, "Please correct the errors below."
  end
end
