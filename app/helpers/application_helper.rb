module ApplicationHelper
  BODY_TAGS = %w[p h2 h3 h4 ul ol li a strong em b i blockquote img figure figcaption video source br hr sup sub
                 table thead tbody tr th td code pre div span].freeze
  # Inline SVG for charts and maps (the author draws them as part of a post).
  SVG_TAGS = %w[svg g path circle rect line polyline polygon text title desc].freeze
  BODY_ATTRIBUTES = %w[href src alt title class controls poster preload width height type loading style
                       viewBox xmlns role aria-label aria-hidden focusable transform d fill fill-opacity fill-rule
                       stroke stroke-width stroke-opacity stroke-dasharray stroke-linecap stroke-linejoin
                       cx cy r x y x1 x2 y1 y2 points text-anchor font-family font-size font-weight
                       dominant-baseline preserveAspectRatio opacity].freeze

  # Post bodies are HTML written by the owner; still, only known tags and attributes get through.
  def post_body(post)
    sanitize(post.body, tags: BODY_TAGS + SVG_TAGS, attributes: BODY_ATTRIBUTES)
  end

  def post_date(time) = time.in_time_zone("Eastern Time (US & Canada)").strftime("%B %-d, %Y")

  def site_links
    PagesController::PUBLICATIONS
  end
end
