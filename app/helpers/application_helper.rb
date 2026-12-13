module ApplicationHelper
  BODY_TAGS = %w[p h2 h3 h4 ul ol li a strong em b i blockquote img figure figcaption video source br hr sup sub
                 table thead tbody tr th td code pre].freeze
  BODY_ATTRIBUTES = %w[href src alt title class controls poster preload width height type loading].freeze

  # Post bodies are HTML written by the owner; still, only known tags and attributes get through.
  def post_body(post)
    sanitize(post.body, tags: BODY_TAGS, attributes: BODY_ATTRIBUTES)
  end

  def post_date(time) = time.in_time_zone("Eastern Time (US & Canada)").strftime("%B %-d, %Y")

  def site_links
    PagesController::PUBLICATIONS
  end
end
