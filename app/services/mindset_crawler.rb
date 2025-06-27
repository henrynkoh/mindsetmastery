require 'httparty'

class MindsetCrawler
  def self.crawl
    new.crawl
  end

  def crawl
    mindset_tips = []
    mindset_tips.concat(fetch_quotes)
    mindset_tips.concat(fetch_news)
    
    mindset_tips.each do |tip|
      MindsetTip.create!(tip) unless MindsetTip.exists?(topic: tip[:topic])
    end
  rescue StandardError => e
    Rails.logger.error("Mindset crawling failed: #{e.message}")
    []
  end

  private

  def fetch_quotes
    response = HTTParty.get('https://api.quotable.io/quotes/random?tags=success,inspirational&limit=5')
    return [] unless response.success?

    response.map do |quote|
      {
        topic: quote['content'].split('.').first[0..50],
        industry: 'Personal Growth',
        strategy: "Reflect on this: #{quote['content']}",
        case_study: "#{quote['author']} demonstrated this principle through their work.",
        sentiment: 'positive',
        source_url: 'https://api.quotable.io'
      }
    end
  rescue StandardError => e
    Rails.logger.error("Quote fetching failed: #{e.message}")
    []
  end

  def fetch_news
    return [] unless ENV['NEWSAPI_KEY']

    response = HTTParty.get(
      "https://newsapi.org/v2/everything?q=mindset+success&apiKey=#{ENV['NEWSAPI_KEY']}&pageSize=5"
    )
    return [] unless response.success?

    response['articles'].map do |article|
      {
        topic: article['title'][0..50],
        industry: 'Technology',
        strategy: article['description'],
        case_study: article['content'],
        sentiment: 'positive',
        source_url: article['url']
      }
    end
  rescue StandardError => e
    Rails.logger.error("News fetching failed: #{e.message}")
    []
  end
end 