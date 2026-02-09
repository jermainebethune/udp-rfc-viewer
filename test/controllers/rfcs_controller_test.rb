require "test_helper"

class RfcsControllerTest < ActionDispatch::IntegrationTest
  test "show renders rfc detail" do
    get protocol_rfc_url("udp", 768)
    assert_response :success
    assert_select "h1", /768/
  end

  test "show returns 404 for wrong protocol" do
    get protocol_rfc_url("quic", 768)
    assert_response :not_found
  end

  test "show returns 404 for unknown rfc" do
    get protocol_rfc_url("udp", 99999)
    assert_response :not_found
  end
end
