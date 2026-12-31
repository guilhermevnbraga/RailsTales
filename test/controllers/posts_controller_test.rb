require "test_helper"

class PostsControllerTest < ActionDispatch::IntegrationTest
  test "home lista os posts" do
    get root_url
    assert_response :success
  end

  test "criar post exige login" do
    assert_no_difference "Post.count" do
      post posts_url, params: { post: { title: "t", content: "c" } }
    end
    assert_redirected_to new_session_path
  end

  test "usuario logado cria post" do
    sign_in users(:one)
    assert_difference "Post.count", 1 do
      post posts_url, params: { post: { title: "Titulo", content: "Texto" } }
    end
    assert_redirected_to root_path
  end

  test "post sem titulo e recusado" do
    sign_in users(:one)
    assert_no_difference "Post.count" do
      post posts_url, params: { post: { title: "", content: "Texto" } }
    end
    assert_response :unprocessable_entity
  end

  test "so o dono edita o post" do
    sign_in users(:two)
    patch post_url(posts(:one)), params: { post: { title: "x", content: "y" } }
    assert_redirected_to root_path
    assert_not_equal "x", posts(:one).reload.title
  end
end
