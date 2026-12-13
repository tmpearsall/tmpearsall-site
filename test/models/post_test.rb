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

  test "import! creates a draft, then publishes and unpublishes by status" do
    data = { "slug" => "a-post", "title" => "A post", "body" => "<p>x</p>" }
    post = Post.import!(data)
    assert_not post.published?
    Post.import!(data.merge("status" => "published"))
    assert post.reload.published?
    Post.import!(data.merge("title" => "Renamed"))
    assert post.reload.published?
    assert_equal "Renamed", post.title
    Post.import!(data.merge("status" => "draft"))
    assert_not post.reload.published?
  end

  test "sync_from_files! loads db/posts and is safe to repeat" do
    Dir.mktmpdir do |dir|
      File.write(File.join(dir, "p.json"), { slug: "from-file", title: "T", body: "<p>x</p>", status: "published" }.to_json)
      2.times { Post.sync_from_files!(File.join(dir, "*.json")) }
    end
    assert_equal 1, Post.where(slug: "from-file").count
    assert Post.find_by!(slug: "from-file").published?
  end
end
