namespace :posts do
  desc "Publish a post by slug"
  task :publish, [ :slug ] => :environment do |_t, args|
    post = Post.find_by!(slug: args[:slug])
    post.publish!
    puts "Published #{post.slug} at #{post.published_at}"
  end

  desc "Set a post back to draft by slug"
  task :unpublish, [ :slug ] => :environment do |_t, args|
    post = Post.find_by!(slug: args[:slug])
    post.unpublish!
    puts "#{post.slug} is a draft again"
  end

  desc "Create or update a post from a JSON file (title, slug, summary, body, image_url, author, status). New posts are drafts."
  task :import, [ :path ] => :environment do |_t, args|
    post = Post.import!(JSON.parse(File.read(args[:path])))
    puts "Saved #{post.slug} (#{post.status})"
  end

  desc "Import every db/posts/*.json (also runs when the server boots)"
  task sync: :environment do
    Post.sync_from_files!.each { |post| puts "Synced #{post.slug} (#{post.status})" }
  end
end
