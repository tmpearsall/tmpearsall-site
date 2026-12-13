# Load the posts in db/posts/*.json once the app is up. Web server only: not tests, rake, console or the asset build.
# Idempotent, never deletes, and a failure must not stop the site.
Rails.application.config.after_initialize do
  next unless $PROGRAM_NAME.include?("puma")

  begin
    Post.sync_from_files! if Post.table_exists?
  rescue => e
    warn "post sync failed: #{e.class}: #{e.message}"
  end
end
