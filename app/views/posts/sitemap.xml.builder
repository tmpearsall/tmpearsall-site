xml.instruct!
xml.urlset xmlns: "http://www.sitemaps.org/schemas/sitemap/0.9" do
  xml.url { xml.loc "#{site_base}/" }
  @posts.each do |post|
    xml.url do
      xml.loc "#{site_base}#{post_path(post)}"
      xml.lastmod post.updated_at.iso8601
    end
  end
end
