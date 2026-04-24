require "rails_helper"

RSpec.describe "Quote flow", type: :system do
  it "lets a customer create a quote and a supplier submit a response" do
    quote_attributes = attributes_for(
      :quote,
      customer_name: "Jane Buyer",
      customer_email: "jane@example.com",
      customer_phone: "555-0100"
    )
    quote_response_attributes = attributes_for(
      :quote_response,
      supplier_name: "Acme Supply",
      supplier_email: "sales@acme.example"
    )

    visit root_path

    click_link "New Quote Request"

    fill_in "quote_customer_name", with: quote_attributes[:customer_name]
    fill_in "quote_customer_email", with: quote_attributes[:customer_email]
    fill_in "quote_customer_phone", with: quote_attributes[:customer_phone]
    fill_in "quote_material_description", with: quote_attributes[:material_description]
    fill_in "quote_quantity", with: quote_attributes[:quantity]
    fill_in "quote_unit", with: quote_attributes[:unit]
    fill_in "quote_delivery_location", with: quote_attributes[:delivery_location]
    check "quote_share_contact_info"

    click_button "Submit Quote Request"

    expect(page).to have_content("Quote request created successfully")
    expect(page).to have_content(quote_attributes[:material_description])
    expect(page).to have_content("No supplier bids yet")

    fill_in "quote_response_supplier_name", with: quote_response_attributes[:supplier_name]
    fill_in "quote_response_supplier_email", with: quote_response_attributes[:supplier_email]
    fill_in "quote_response_price", with: quote_response_attributes[:price]
    fill_in "quote_response_delivery_days", with: quote_response_attributes[:delivery_days]
    fill_in "quote_response_contact_info", with: quote_response_attributes[:contact_info]
    fill_in "quote_response_notes", with: quote_response_attributes[:notes]

    click_button "Submit Quote Response"

    expect(page).to have_content("Quote response submitted successfully!")
    expect(page).to have_content("Supplier Bids")
    expect(page).to have_content(quote_response_attributes[:supplier_name])
    expect(page).to have_content("$125.50")
    expect(page).to have_content("Best Offer")
  end
end
