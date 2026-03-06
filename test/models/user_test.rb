require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "normalizes username and email" do
    user = User.new(
      username: "  MixedCase ",
      full_name: " Name ",
      email: " USER@Example.COM ",
      password: "password123",
      password_confirmation: "password123"
    )

    assert user.valid?
    assert_equal "mixedcase", user.username
    assert_equal "user@example.com", user.email
    assert_equal "Name", user.full_name
  end
end
