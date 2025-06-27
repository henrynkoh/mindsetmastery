require 'google/apis/youtube_v3'

class YouTubeUploader
  def self.upload(video)
    new.upload(video)
  end

  def upload(video)
    return unless video.status == 'produced'
    return unless video.video_path && File.exist?(video.video_path)

    begin
      youtube = setup_youtube_client
      upload_video(youtube, video)
      video.update!(status: 'uploaded')
    rescue StandardError => e
      Rails.logger.error("YouTube upload failed: #{e.message}")
      video.update!(status: 'failed')
    end
  end

  private

  def setup_youtube_client
    youtube = Google::Apis::YoutubeV3::YouTubeService.new
    youtube.client_options.application_name = 'MindsetMastery'
    youtube.authorization = Google::Auth::ServiceAccountCredentials.make_creds(
      json_key_io: StringIO.new(ENV['GOOGLE_CREDENTIALS']),
      scope: 'https://www.googleapis.com/auth/youtube.upload'
    )
    youtube
  end

  def upload_video(youtube, video)
    snippet = Google::Apis::YoutubeV3::VideoSnippet.new(
      title: generate_title(video),
      description: generate_description(video),
      tags: ['Mindset', 'Self-Control', 'Personal Growth', 'Motivation', 'Success'],
      category_id: '27' # Education category
    )

    status = Google::Apis::YoutubeV3::VideoStatus.new(
      privacy_status: 'public',
      self_declared_made_for_kids: false
    )

    video_object = Google::Apis::YoutubeV3::Video.new(
      snippet: snippet,
      status: status
    )

    response = youtube.insert_video(
      'snippet,status',
      video_object,
      upload_source: video.video_path,
      content_type: 'video/mp4'
    )

    video.update!(youtube_id: response.id)
  end

  def generate_title(video)
    "#{video.mindset_tip.topic} | Daily Mindset Tips"
  end

  def generate_description(video)
    <<~DESCRIPTION
      Transform your mindset with daily tips and strategies!
      
      Today's Insight:
      #{video.mindset_tip.strategy}
      
      Real-World Application:
      #{video.mindset_tip.case_study}
      
      Subscribe for daily mindset transformation tips!
      
      #Mindset #PersonalGrowth #Success
      
      Source: #{video.mindset_tip.source_url}
      
      *For informational purposes only. Consult professionals for specific advice.
    DESCRIPTION
  end
end 