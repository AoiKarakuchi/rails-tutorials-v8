require "test_helper"

class SiteLayoutTest < ActionDispatch::IntegrationTest
  def setup
    @user = users(:michael)
  end

  test "layout links" do
    get root_path
    assert_template "static_pages/home"
    assert_dom "a[href=?]", root_path, 2
    assert_dom "a[href=?]", help_path
    assert_dom "a[href=?]", about_path
    assert_dom "a[href=?]", contact_path
    assert_dom "a[href=?]", signup_path
    assert_dom "a[href=?]", login_path
    assert_dom "a[href=?]", users_path, 0
    assert_dom "a[href=?]", user_path(@user), 0
    assert_dom "a[href=?]", edit_user_path(@user), 0
    assert_dom "a[href=?]", logout_path, 0
    get help_path
    assert_dom "title", full_title("Help")
    get about_path
    assert_dom "title", full_title("About")
    get contact_path
    assert_dom "title", full_title("Contact")
    get signup_path
    assert_dom "title", full_title("Sign up")
    get login_path
    assert_dom "title", full_title("Log in")
    assert_dom "a[href=?]", signup_path

    log_in_as(@user)
    get root_path
    assert_dom "a[href=?]", root_path, 2
    assert_dom "a[href=?]", help_path
    assert_dom "a[href=?]", about_path
    assert_dom "a[href=?]", contact_path
    assert_dom "a[href=?]", signup_path, 0
    assert_dom "a[href=?]", login_path, 0
    assert_dom "a[href=?]", users_path
    assert_dom "a[href=?]", user_path(@user)
    assert_dom "a[href=?]", edit_user_path(@user)
    assert_dom "a[href=?]", logout_path
    assert_dom "a[href=?]", following_user_path(@user)
    assert_match @user.following.count.to_s, response.body
    assert_dom "a[href=?]", followers_user_path(@user)
    assert_match @user.followers.count.to_s, response.body
    get users_path
    assert_dom "title", full_title("All users")
    get user_path(@user)
    assert_dom "title", full_title(@user.name)
    get edit_user_path(@user)
    assert_dom "title", full_title("Edit user")
  end
end
