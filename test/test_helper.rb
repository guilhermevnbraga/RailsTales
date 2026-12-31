ENV["RAILS_ENV"] ||= "test"
ENV["GOOGLE_APP_EMAIL"] ||= "app@example.com"
require_relative "../config/environment"
require "rails/test_help"

module ActiveSupport
  class TestCase
    parallelize(workers: :number_of_processors, with: :threads)
    fixtures :all
  end
end

class ActionDispatch::IntegrationTest
  def sign_in(user)
    post sessions_url, params: { email: user.email, password: "senha123" }
  end
end
