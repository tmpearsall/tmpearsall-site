xml.instruct!
xml.feed xmlns: "http://www.w3.org/2005/Atom" do
  xml.title site_name
  xml.id "#{site_base}/"
  xml.link rel: "self", href: "#{site_base}/feed"
  xml.link rel: "alternate", href: "#{site_base}/"
  xml.updated((@posts.first&.updated_at || Time.current).iso8601)
  @posts.each do |post|
    xml.entry do
      xml.title post.title
      xml.id "#{site_base}#{post_path(post)}"
      xml.link rel: "alternate", href: "#{site_base}#{post_path(post)}"
      xml.published post.published_at.iso8601
      xml.updated post.updated_at.iso8601
      xml.author { xml.name post.author }
      xml.summary post.summary.presence || post.title
    end
  end
end
