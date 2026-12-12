require "test_helper"

class PostTest < ActiveSupport::TestCase
  test "publish! and unpublish!" do
    post = Post.create!(title: "T", slug: "t", body: "<p>x</p>")
    assert_not post.published?
    post.publish!
    assert post.reload.published?
    assert post.published_at
    post.unpublish!
    assert_nil post.reload.published_at
  end

  test "slug must be url-safe and unique" do
    Post.create!(title: "T", slug: "t", body: "x")
    assert_not Post.new(title: "U", slug: "t", body: "x").valid?
    assert_not Post.new(title: "U", slug: "Bad Slug", body: "x").valid?
  end

  test "future published_at stays hidden" do
    Post.create!(title: "F", slug: "f", body: "x", status: "published", published_at: 1.day.from_now)
    assert_empty Post.published
  end
end
