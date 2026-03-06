require "test_helper"

class LabelTest < ActiveSupport::TestCase
  test "requires unique name per project" do
    duplicate = Label.new(project: projects(:alpha), name: labels(:bug).name, color: "#111111")

    assert_not duplicate.valid?
    assert_includes duplicate.errors[:name], "has already been taken"
  end
end
