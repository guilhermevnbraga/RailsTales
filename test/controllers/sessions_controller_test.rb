require "test_helper"

class SessionsControllerTest < ActionDispatch::IntegrationTest
  test "login com senha certa redireciona para a home" do
    post sessions_url, params: { email: users(:one).email, password: "senha123" }
    assert_redirected_to root_path
  end

  test "login com senha errada renderiza o formulario com erro" do
    post sessions_url, params: { email: users(:one).email, password: "errada" }
    assert_response :unprocessable_entity
    assert_match "Invalid email or password", response.body
  end

  test "logout limpa a sessao" do
    sign_in users(:one)
    delete session_url(1)
    assert_redirected_to root_path
  end
end
