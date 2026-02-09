require "test_helper"

class ProtocolTest < ActiveSupport::TestCase
  test "requires name" do
    protocol = Protocol.new(slug: "test", description: "Test")
    assert_not protocol.valid?
    assert_includes protocol.errors[:name], "can't be blank"
  end

  test "requires unique slug" do
    protocol = Protocol.new(name: "Test", slug: protocols(:udp).slug, description: "Test")
    assert_not protocol.valid?
    assert_includes protocol.errors[:slug], "has already been taken"
  end

  test "to_param returns slug" do
    assert_equal "udp", protocols(:udp).to_param
  end

  test "has many rfcs" do
    assert_equal 2, protocols(:udp).rfcs.count
  end
end
