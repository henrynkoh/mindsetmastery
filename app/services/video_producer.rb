require 'open3'

class VideoProducer
  def self.produce(video)
    new.produce(video)
  end

  def produce(video)
    return if video.status != 'approved'

    begin
      generate_audio(video)
      download_stock_video(video)
      create_video(video)
      video.update!(status: 'produced')
    rescue StandardError => e
      Rails.logger.error("Video production failed: #{e.message}")
      video.update!(status: 'failed')
    ensure
      cleanup_temp_files(video)
    end
  end

  private

  def generate_audio(video)
    script_file = "tmp/script_#{video.id}.txt"
    File.write(script_file, video.script)
    
    cmd = "gtts-cli -f #{script_file} -o tmp/audio_#{video.id}.mp3"
    stdout, stderr, status = Open3.capture3(cmd)
    
    raise "Audio generation failed: #{stderr}" unless status.success?
  end

  def download_stock_video(video)
    return unless ENV['PEXELS_API_KEY']

    response = HTTParty.get(
      'https://api.pexels.com/videos/search',
      headers: { 'Authorization' => ENV['PEXELS_API_KEY'] },
      query: { query: 'motivation success', per_page: 1 }
    )

    video_url = response['videos'].first['video_files'].first['link']
    system("curl -o tmp/stock_#{video.id}.mp4 '#{video_url}'")
  end

  def create_video(video)
    script = <<~PYTHON
      from moviepy.editor import VideoFileClip, TextClip, CompositeVideoClip, AudioFileClip
      video = VideoFileClip("tmp/stock_#{video.id}.mp4").subclip(0, 60)
      audio = AudioFileClip("tmp/audio_#{video.id}.mp3")
      text = TextClip("#{video.script}", fontsize=30, color='white', size=(1080, 1920))
      text = text.set_duration(60)
      final = CompositeVideoClip([video, text.set_pos('center')])
      final = final.set_audio(audio)
      final.write_videofile("public/videos/#{video.id}.mp4", fps=24)
      video.save_frame("public/thumbnails/#{video.id}.jpg", t=1)
    PYTHON

    script_file = "tmp/generate_#{video.id}.py"
    File.write(script_file, script)
    
    stdout, stderr, status = Open3.capture3("python3 #{script_file}")
    raise "Video creation failed: #{stderr}" unless status.success?

    video.update!(
      video_path: "public/videos/#{video.id}.mp4",
      thumbnail_path: "public/thumbnails/#{video.id}.jpg"
    )
  end

  def cleanup_temp_files(video)
    FileUtils.rm_f([
      "tmp/script_#{video.id}.txt",
      "tmp/audio_#{video.id}.mp3",
      "tmp/stock_#{video.id}.mp4",
      "tmp/generate_#{video.id}.py"
    ])
  end
end 