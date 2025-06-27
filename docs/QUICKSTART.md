# MindsetMastery QuickStart Guide

## Table of Contents
1. [5-Minute Setup](#5-minute-setup)
2. [First Video Creation](#first-video-creation)
3. [Channel Configuration](#channel-configuration)
4. [Content Strategy](#content-strategy)
5. [Automation Setup](#automation-setup)
6. [Monitoring & Analytics](#monitoring--analytics)
7. [Next Steps](#next-steps)

## 5-Minute Setup

### Prerequisites Installation
```bash
# macOS
brew update
brew install rbenv ruby-build python3 ffmpeg redis imagemagick

# Ubuntu
sudo apt-get update
sudo apt-get install -y ruby python3 ffmpeg redis-server imagemagick

# Windows (with Chocolatey)
choco install ruby python ffmpeg redis imagemagick
```

### Project Setup
```bash
# Clone repository
git clone https://github.com/yourusername/mindsetmastery.git
cd mindsetmastery

# Install dependencies
bundle install
pip install -r requirements.txt

# Configure environment
cp .env.example .env
cp config/database.yml.example config/database.yml

# Initialize database
rails db:setup

# Start services
redis-server
bundle exec sidekiq
rails server
```

### Quick Configuration
1. API Keys Setup
   ```bash
   # .env file
   NEWSAPI_KEY=your_key
   PEXELS_API_KEY=your_key
   GOOGLE_CREDENTIALS=your_json
   ```

2. YouTube Channel
   ```bash
   # .env file
   YOUTUBE_CHANNEL_ID=your_channel_id
   YOUTUBE_UPLOAD_PRIVACY=public
   ```

3. Content Settings
   ```bash
   # .env file
   CONTENT_LANGUAGE=en
   CONTENT_FILTER_KEYWORDS=mindset,motivation,success
   ```

## First Video Creation

### Manual Content Creation
1. Access Dashboard
   ```bash
   open http://localhost:3000
   ```

2. Create Mindset Tip
   ```ruby
   # Example content
   {
     title: "Power of Small Habits",
     content: "Small daily improvements compound into remarkable results.",
     category: "habit-formation",
     keywords: ["habits", "growth", "consistency"]
   }
   ```

3. Generate Video
   ```ruby
   # Example settings
   {
     template: "standard",
     duration: 60,
     background_music: "motivational",
     voice: "neural-en-US"
   }
   ```

### Automated Pipeline Test
```bash
# Test content crawling
rails runner "CrawlMindsetTipsJob.perform_now"

# Test video production
rails runner "ProduceVideoJob.perform_now(MindsetTip.last.id)"

# Test YouTube upload
rails runner "Video.last.upload_to_youtube"
```

## Channel Configuration

### Brand Setup
1. Channel Art
   - Banner (2560x1440px)
   - Profile (800x800px)
   - Video Watermark (150x150px)

2. Channel Info
   ```yaml
   # Example configuration
   name: "MindsetMastery"
   description: |
     Daily mindset tips for personal growth and success.
     🎯 Self-improvement
     💡 Productivity hacks
     🚀 Success strategies
   keywords:
     - mindset
     - motivation
     - personal growth
     - success tips
   ```

3. Playlists Structure
   ```yaml
   playlists:
     - name: "Self-Control Mastery"
       description: "Tips for building willpower and discipline"
     - name: "Success Mindset"
       description: "Strategies for developing a growth mindset"
     - name: "AI Era Adaptation"
       description: "Thriving in the age of artificial intelligence"
   ```

### Video Settings
```yaml
# Default video configuration
format:
  resolution: 1080x1920
  fps: 30
  bitrate: "2M"

branding:
  intro: 2s
  outro: 3s
  watermark: bottom-right

metadata:
  title_template: "{topic} | Daily Mindset Tips 🚀"
  description_template: |
    Transform your mindset with this powerful strategy!
    
    Today's Insight:
    {content}
    
    Key Takeaways:
    • {point1}
    • {point2}
    • {point3}
    
    🎯 Action Steps:
    1. {action1}
    2. {action2}
    3. {action3}
```

## Content Strategy

### Content Calendar
```yaml
# Weekly schedule
Monday: Career Growth
Tuesday: Personal Development
Wednesday: Productivity
Thursday: Mental Strength
Friday: Success Habits

# Time slots (PDT)
morning: 7:00 AM
afternoon: 12:00 PM
evening: 6:00 PM
```

### Content Categories
1. Self-Control (40%)
   - Habit formation
   - Willpower training
   - Time management
   - Focus techniques

2. Success Mindset (40%)
   - Goal setting
   - Positive psychology
   - Growth mindset
   - Leadership

3. AI Era Adaptation (20%)
   - Digital literacy
   - Future skills
   - Tech-life balance
   - Innovation mindset

### Content Guidelines
```yaml
# Video structure
intro: 3s
main_content: 45s
call_to_action: 7s
outro: 5s

# Text guidelines
title_length: 40-60 chars
description_length: 300-500 chars
hashtags_count: 15-20

# Visual guidelines
text_size: 72pt
font: Montserrat
colors:
  primary: "#2E3192"
  secondary: "#FFFFFF"
  accent: "#FFD700"
```

## Automation Setup

### Scheduled Jobs
```ruby
# config/schedule.rb
every 1.day, at: '6:00 am' do
  runner "CrawlMindsetTipsJob.perform_later"
end

every 1.day, at: '8:00 am' do
  runner "ProduceVideoJob.perform_later"
end

every 1.day, at: '4:00 pm' do
  runner "YouTubeUploadJob.perform_later"
end
```

### Error Handling
```ruby
# Example error handling configuration
Sidekiq.configure_server do |config|
  config.redis = { url: ENV['REDIS_URL'] }
  
  config.error_handlers << Proc.new do |ex, ctx_hash|
    Bugsnag.notify(ex, ctx_hash)
  end
end
```

### Monitoring Setup
```yaml
# Monitoring configuration
health_check:
  endpoints:
    - /health
    - /metrics
    - /sidekiq
  interval: 5m
  timeout: 30s

alerts:
  disk_space: 80%
  cpu_usage: 90%
  memory_usage: 85%
  error_rate: 5%
```

## Monitoring & Analytics

### Dashboard Access
```bash
# Main dashboard
open http://localhost:3000/dashboard

# Sidekiq dashboard
open http://localhost:3000/sidekiq

# Metrics dashboard
open http://localhost:3000/metrics
```

### Key Metrics
```yaml
# Performance metrics
system:
  - cpu_usage
  - memory_usage
  - disk_space
  - job_queue_length

content:
  - crawling_success_rate
  - content_quality_score
  - video_generation_time
  - upload_success_rate

youtube:
  - views
  - watch_time
  - engagement_rate
  - subscriber_growth
```

### Reports
```ruby
# Generate reports
rails runner "Reports::Daily.generate"
rails runner "Reports::Weekly.generate"
rails runner "Reports::Monthly.generate"
```

## Next Steps

### Optimization
1. Content Quality
   - A/B test titles
   - Analyze engagement patterns
   - Optimize posting times
   - Refine content categories

2. Video Production
   - Create custom templates
   - Improve transitions
   - Enhance audio quality
   - Add special effects

3. Channel Growth
   - Cross-platform promotion
   - Collaboration strategy
   - Community engagement
   - SEO optimization

### Advanced Features
```yaml
# Features to explore
analytics:
  - Custom reporting
  - Predictive analytics
  - Audience insights
  - ROI tracking

automation:
  - Smart scheduling
  - Content optimization
  - Thumbnail generation
  - Comment management

integration:
  - Social media cross-posting
  - Email marketing
  - Website widgets
  - Mobile app
```

### Resources
1. Documentation
   - [Full Manual](MANUAL.md)
   - [Content Creator Guide](CONTENT_CREATOR_TUTORIAL.md)
   - [API Documentation](API.md)
   - [Contributing Guide](CONTRIBUTING.md)

2. Community
   - [Discord Server](https://discord.gg/mindsetmastery)
   - [GitHub Discussions](https://github.com/yourusername/mindsetmastery/discussions)
   - [YouTube Community](https://youtube.com/c/mindsetmastery/community)
   - [Blog](https://mindsetmastery.com/blog)

3. Support
   - [FAQ](https://mindsetmastery.com/faq)
   - [Troubleshooting](https://mindsetmastery.com/troubleshooting)
   - [Contact Support](https://mindsetmastery.com/support)
   - [Feature Requests](https://mindsetmastery.com/features)

## Quick Troubleshooting
- Videos not generating? Check FFmpeg: `ffmpeg -version`
- Upload failing? Verify YouTube credentials
- Content missing? Check API keys in `.env`

Need help? Email support@mindsetmastery.com 