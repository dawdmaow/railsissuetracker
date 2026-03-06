require "test_helper"

class MembershipTest < ActiveSupport::TestCase
  test "prevents duplicate user membership in same project" do
    duplicate = Membership.new(project: projects(:alpha), user: users(:bob), role: :member)

    assert_not duplicate.valid?
    assert duplicate.errors.of_kind?(:user_id, :taken)
  end
end
