class CrawlMindsetTipsJob < ApplicationJob
  queue_as :default

  def perform
    Rails.logger.info "Starting mindset tips crawl"
    MindsetCrawler.crawl
    Rails.logger.info "Completed mindset tips crawl"
  end
end 