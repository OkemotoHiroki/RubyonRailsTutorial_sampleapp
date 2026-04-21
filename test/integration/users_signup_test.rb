require "test_helper"

class UsersSignupTest < ActionDispatch::IntegrationTest
  # test "the truth" do
  #   assert true
  # end
  test "invalid signup infrmation" do
    get signup_path
    assert_no_difference "User.count" do
      post users_path, params: { user: { name: "",
                                         email: "user@invalid",
                                         password: "foo",
                                         password_confirmation: "bar" } }
    end
    assert_response :unprocessable_entity
    assert_select "div#error_explanation"
  end
  test "valid signup information" do
  get signup_path
  assert_difference "User.count", 1 do
    post users_path, params: { user: { name:  "Example User",
                                       email: "user@example.com",
                                       password:              "password",
                                       password_confirmation: "password" } }
  end

  # ① リダイレクト先を確認
  user = User.last
  assert_redirected_to user

  # ② リダイレクトを追う
  follow_redirect!

  # ③ レスポンス確認
  assert_response :success

  # ④ 表示内容を確認
  assert_select "h1", text: user.name
end
end
