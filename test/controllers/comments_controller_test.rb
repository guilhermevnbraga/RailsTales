require "test_helper"

class CommentsControllerTest < ActionDispatch::IntegrationTest
  test "usuario logado comenta" do
    sign_in users(:one)
    assert_difference "Comment.count", 1 do
      post post_comments_url(posts(:one)), params: { comment: { content: "legal" } }
    end
    assert_redirected_to root_path
  end
end
