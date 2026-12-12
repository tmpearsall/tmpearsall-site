require "test_helper"

class PostsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @live = Post.create!(title: "Live piece", slug: "live-piece", summary: "A summary.", body: "<p>Hello world.</p>",
                         status: "published", published_at: 1.day.ago)
    @draft = Post.create!(title: "Secret draft", slug: "secret-draft", body: "<p>Not yet.</p>")
  end

  test "writing index lists published posts only" do
    get writing_path
    assert_response :success
    assert_select "a.title", text: "Live piece"
    assert_select "a.title", text: "Secret draft", count: 0
  end

  test "empty writing index says so" do
    Post.delete_all
    get writing_path
    assert_select ".empty"
  end

  test "published post shows with canonical and article data" do
    get post_path(@live)
    assert_response :success
    assert_select "h1", "Live piece"
    assert_select "link[rel=canonical]"
    assert_includes response.body, '"@type":"Article"'
  end

  test "draft is not found" do
    get post_path(@draft)
    assert_response :not_found
  end

  test "script tags are stripped from bodies" do
    @live.update!(body: "<p>ok</p><script>alert(1)</script>")
    get post_path(@live)
    assert_not_includes response.body.split("<article>").last, "<script>alert"
  end

  test "sitemap and feed exclude drafts" do
    get "/sitemap.xml"
    assert_includes response.body, "live-piece"
    assert_not_includes response.body, "secret-draft"
    get "/feed"
    assert_includes response.body, "Live piece"
    assert_not_includes response.body, "Secret draft"
  end

  test "robots points at the sitemap" do
    get "/robots.txt"
    assert_includes response.body, "Sitemap:"
  end
end
