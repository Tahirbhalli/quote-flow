require "test_helper"

class QuotesFlowTest < ActionDispatch::IntegrationTest
  test "invalid quote submission re-renders the model-backed form with errors and values" do
    assert_no_difference("Quote.count") do
      post quotes_path, params: {
        quote: {
          customer_name: "",
          customer_email: "invalid-email",
          customer_phone: "",
          material_description: "Steel Beams",
          quantity: 0,
          unit: "tons",
          delivery_location: "",
          share_contact_info: "1"
        }
      }
    end

    assert_response :unprocessable_entity
    assert_select "form[action='#{quotes_path}']" do
      assert_select "textarea[name='quote[material_description]']", text: "Steel Beams"
      assert_select "input[name='quote[share_contact_info]'][checked='checked']"
    end
    assert_select "#error_explanation, .bg-red-50", text: /prevented this quote from being saved/i
  end
end
