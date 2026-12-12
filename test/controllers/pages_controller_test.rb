require "test_helper"

class PagesControllerTest < ActionDispatch::IntegrationTest
  test "home shows name and publication links" do
    get root_path
    assert_response :success
    assert_select "h1", "Troy M. Pearsall"
    assert_select "a[href='https://doayni.com']"
    assert_select "a[href='https://oluwadi.com']"
    assert_select "a[href='https://osparna.com']"
    assert_select "a[href='https://parallexllc.com']"
    assert_select "a[href='https://parallexprints.com']"
  end

  test "home lists latest published writing only" do
    Post.create!(title: "Out", slug: "out", body: "x", status: "published", published_at: 1.day.ago)
    Post.create!(title: "Hidden", slug: "hidden", body: "x")
    get root_path
    assert_select "a.title", text: "Out"
    assert_select "a.title", text: "Hidden", count: 0
  end

  test "about and publications render" do
    get about_path
    assert_response :success
    assert_select "h1", "About"
    get publications_path
    assert_response :success
    assert_select "a[href='https://parallexprints.com']"
  end

  test "a post cannot take a reserved slug" do
    assert_not Post.new(title: "A", slug: "about", body: "x").valid?
  end
end
