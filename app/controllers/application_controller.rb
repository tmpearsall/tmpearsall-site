class ApplicationController < ActionController::Base
  allow_browser versions: :modern
  before_action :send_www_to_apex

  helper_method :site_base, :site_name

  SITE_NAME = "Troy M. Pearsall".freeze

  def site_name = SITE_NAME

  # The address search engines should treat as the real one.
  def site_base
    Rails.env.production? ? "https://#{site_host}" : request.base_url
  end

  private

  def site_host = ENV.fetch("SITE_HOST", "tmpearsall.com")

  def send_www_to_apex
    return unless Rails.env.production? && request.host == "www.#{site_host}"
    redirect_to "https://#{site_host}#{request.fullpath}", status: :moved_permanently, allow_other_host: true
  end
end
