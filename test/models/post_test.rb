require "test_helper"

class PostTest < ActiveSupport::TestCase
  test "titulo e conteudo sao obrigatorios" do
    assert_not Post.new(user: users(:one)).valid?
    assert Post.new(user: users(:one), title: "a", content: "b").valid?
  end
end
