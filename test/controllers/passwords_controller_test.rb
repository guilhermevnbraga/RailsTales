require "test_helper"

class PasswordsControllerTest < ActionDispatch::IntegrationTest
  test "pedir redefinicao envia o e-mail" do
    assert_emails 1 do
      post passwords_url, params: { email: users(:one).email }
    end
    assert_redirected_to new_session_path
  end

  test "e-mail desconhecido nao envia nada" do
    assert_no_emails do
      post passwords_url, params: { email: "ninguem@example.com" }
    end
  end

  test "token valido troca a senha" do
    token = users(:one).signed_id(purpose: "password_reset", expires_in: 15.minutes)
    patch password_url(token), params: { user: { password: "nova123", password_confirmation: "nova123" } }
    assert_redirected_to new_session_path
    assert users(:one).reload.authenticate("nova123")
  end
end
