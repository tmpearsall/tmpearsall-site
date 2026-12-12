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

  desc "Create or update a post from a JSON file (title, slug, summary, body, image_url, author). Always saved as a draft."
  task :import, [ :path ] => :environment do |_t, args|
    data = JSON.parse(File.read(args[:path]))
    post = Post.find_or_initialize_by(slug: data.fetch("slug"))
    post.assign_attributes(data.slice("title", "summary", "body", "image_url", "author").compact)
    post.status = "draft" if post.new_record?
    post.save!
    puts "Saved #{post.slug} (#{post.status})"
  end
end
