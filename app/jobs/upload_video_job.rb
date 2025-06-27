class UploadVideoJob < ApplicationJob
  queue_as :default

  def perform(video_id)
    video = Video.find(video_id)
    Rails.logger.info "Starting YouTube upload for video ##{video_id}"
    YouTubeUploader.upload(video)
    
    if video.reload.status == 'uploaded'
      Rails.logger.info "Video ##{video_id} uploaded successfully"
    else
      Rails.logger.error "Video ##{video_id} upload failed"
    end
  end
end 