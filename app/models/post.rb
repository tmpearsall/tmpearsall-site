# One piece of writing, written in HTML (never markdown).
# Posts are rows in the shared osparna `posts` table (the same table oluwadi, doayni and osparna use).
# This site shows the ones with app_id = "tmpearsall", on the public layer (tenant 1).
# Publishing is a row update (status "published" and a published_at date), so it takes no deploy.
# A draft, or a published_at in the future, is invisible to the public site.
class Post < SharedRecord
  self.table_name = "posts"

  APP_ID = "tmpearsall"

  scope :for_site,   -> { where(app_id: APP_ID, tenant_id: 1) }
  scope :published,  -> { for_site.where(status: "published").where("published_at <= ?", Time.current).order(published_at: :desc) }

  def to_param = slug
  def published? = status == "published"

  def reading_minutes
    words = ActionController::Base.helpers.strip_tags(body).split.size
    [ (words / 220.0).ceil, 1 ].max
  end
end
