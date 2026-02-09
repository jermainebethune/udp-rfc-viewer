require "test_helper"

class RfcTest < ActiveSupport::TestCase
  test "requires number" do
    rfc = Rfc.new(protocol: protocols(:udp), title: "Test", year: 2024, status: "Informational")
    assert_not rfc.valid?
    assert_includes rfc.errors[:number], "can't be blank"
  end

  test "number must be unique" do
    rfc = Rfc.new(protocol: protocols(:quic), number: 768, title: "Duplicate", year: 2024, status: "Informational")
    assert_not rfc.valid?
    assert_includes rfc.errors[:number], "has already been taken"
  end

  test "ietf_url computes correctly" do
    assert_equal "https://www.rfc-editor.org/rfc/rfc768", rfcs(:rfc_768).ietf_url
  end

  test "datatracker_url computes correctly" do
    assert_equal "https://datatracker.ietf.org/doc/rfc768/", rfcs(:rfc_768).datatracker_url
  end

  test "display_name formats correctly" do
    assert_equal "RFC 768", rfcs(:rfc_768).display_name
  end

  test "chronological scope orders by year then number" do
    rfcs = protocols(:udp).rfcs.chronological
    assert_equal [768, 8085], rfcs.pluck(:number)
  end
end
