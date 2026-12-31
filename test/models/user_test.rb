require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "e-mail e obrigatorio e unico" do
    assert_not User.new(password: "x").valid?
    assert_not User.new(email: users(:one).email, password: "x").valid?
  end

  test "autentica pela senha" do
    assert users(:one).authenticate("senha123")
    assert_not users(:one).authenticate("errada")
  end
end
