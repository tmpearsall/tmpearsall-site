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
end
