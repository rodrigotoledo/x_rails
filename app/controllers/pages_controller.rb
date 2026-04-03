class PagesController < ApplicationController
  def home
    @nest_api_url = ENV.fetch("NEST_API_URL", "http://localhost:3001")
    @service_summary = {
      auth: %w[login register profile],
      tweets: %w[latest by_username create comment like dislike retweet unretweet]
    }

    @api_status = NestApi::HealthService.new.status
  rescue NestApi::Error => e
    @api_error = e.message
  end
end
