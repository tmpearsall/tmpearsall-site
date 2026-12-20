# One piece of writing. Written in HTML (never markdown). A draft is invisible to the public site.
class Post < ApplicationRecord
  STATUSES = %w[draft published].freeze
  # Slugs that would collide with the site's own pages.
  RESERVED_SLUGS = %w[about publications writing feed sitemap robots up].freeze

  validates :title, :slug, :body, presence: true
  validates :slug, uniqueness: true, format: { with: /\A[a-z0-9]+(-[a-z0-9]+)*\z/ }
  validates :status, inclusion: { in: STATUSES }
  validates :slug, exclusion: { in: RESERVED_SLUGS, message: "is used by a page on this site" }

  scope :published, -> { where(status: "published").where("published_at <= ?", Time.current).order(published_at: :desc) }

  def to_param = slug
  def published? = status == "published"

  def reading_minutes
    words = ActionController::Base.helpers.strip_tags(body).split.size
    [ (words / 220.0).ceil, 1 ].max
  end

  def publish!(at: Time.current) = update!(status: "published", published_at: published_at || at)
  def unpublish! = update!(status: "draft", published_at: nil)

  POST_FILES = "db/posts/*.json".freeze

  # Create or update one post from a hash (the same keys as a db/posts file). New posts start as drafts.
  # "status" is honoured when present: "published" publishes it, "draft" takes it down. Absent leaves it alone.
  def self.import!(data)
    post = find_or_initialize_by(slug: data.fetch("slug"))
    post.assign_attributes(data.slice("title", "summary", "body", "image_url", "author").compact)
    post.status = "draft" if post.new_record?
    post.save!
    case data["status"]
    when "published"
      # An optional "published_at" keeps the original date of a piece moved here from another site.
      at = data["published_at"].present? ? Time.zone.parse(data["published_at"]) : Time.current
      post.publish!(at: at) unless post.published?
    when "draft" then post.unpublish! if post.published?
    end
    post
  end

  # Import every db/posts/*.json. Safe to run on every boot: it never deletes a post.
  def self.sync_from_files!(glob = Rails.root.join(POST_FILES).to_s)
    Dir[glob].sort.map { |path| import!(JSON.parse(File.read(path))) }
  end
end
