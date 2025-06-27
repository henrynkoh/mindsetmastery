# MindsetMastery - YouTube Shorts Automation

An automated system for creating and publishing daily mindset and self-control focused YouTube Shorts.

## Features

- Automated crawling of motivational content and mindset tips
- Video generation with text-to-speech and visual effects
- Automatic YouTube upload with proper metadata
- Web dashboard for monitoring and management
- Scheduled content creation (Monday-Friday)

## Requirements

- Ruby 3.2.2
- Rails 7.1
- Python 3.x (for video generation)
- Redis (for background jobs)
- FFmpeg (for video processing)
- API Keys:
  - NewsAPI
  - Pexels
  - YouTube Data API v3

## Setup

1. Clone the repository:
```bash
git clone https://github.com/yourusername/mindsetmastery.git
cd mindsetmastery
```

2. Install dependencies:
```bash
bundle install
pip install moviepy gTTS
```

3. Set up environment variables:
Create a `.env` file in the root directory with:
```
NEWSAPI_KEY=your_newsapi_key
PEXELS_API_KEY=your_pexels_api_key
GOOGLE_CREDENTIALS=your_service_account_json
REDIS_URL=redis://localhost:6379/0
```

4. Set up the database:
```bash
rails db:create db:migrate
```

5. Start the services:
```bash
# Start Redis
redis-server

# Start Sidekiq (in a new terminal)
bundle exec sidekiq -C config/sidekiq.yml

# Start Rails server (in a new terminal)
rails server
```

## Usage

1. Visit `http://localhost:3000` to access the dashboard
2. Click "Crawl New Tips" to fetch new content
3. Review and approve videos for production
4. Monitor the process through the dashboard

## Automated Schedule

- Content crawling: Monday-Friday at 6 AM
- Video production: Automatically triggered after approval
- YouTube upload: Automatically triggered after production

## Directory Structure

- `app/services/`: Core functionality (crawling, video production, uploading)
- `app/jobs/`: Background jobs
- `app/models/`: Data models
- `app/views/dashboard/`: Dashboard interface
- `public/videos/`: Generated video files
- `public/thumbnails/`: Video thumbnails

## Contributing

1. Fork the repository
2. Create your feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

## License

This project is licensed under the MIT License - see the LICENSE file for details.
