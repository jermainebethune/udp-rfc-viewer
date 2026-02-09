require "test_helper"

class ProtocolsControllerTest < ActionDispatch::IntegrationTest
  test "index renders successfully" do
    get protocols_url
    assert_response :success
    assert_select "h1", /RFC Viewer/
  end

  test "root renders index" do
    get root_url
    assert_response :success
  end

  test "show renders protocol" do
    get protocol_url("udp")
    assert_response :success
    assert_select "h1", /UDP/
  end

  test "show returns 404 for unknown slug" do
    get protocol_url("nonexistent")
    assert_response :not_found
  end
end
