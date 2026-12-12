class PostsController < ApplicationController
  def index
    @posts = Post.published
  end

  def show
    @post = Post.published.find_by!(slug: params[:slug])
  end

  def feed
    @posts = Post.published.limit(20)
  end

  def sitemap
    @posts = Post.published
  end

  def robots
    render plain: "User-agent: *\nAllow: /\n\nSitemap: #{site_base}/sitemap.xml\n"
  end
end
