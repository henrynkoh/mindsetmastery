class ProduceVideoJob < ApplicationJob
  queue_as :default

  def perform(video_id)
    video = Video.find(video_id)
    Rails.logger.info "Starting video production for video ##{video_id}"
    VideoProducer.produce(video)
    
    if video.reload.status == 'produced'
      Rails.logger.info "Video ##{video_id} produced successfully, queuing upload"
      UploadVideoJob.perform_later(video_id)
    else
      Rails.logger.error "Video ##{video_id} production failed"
    end
  end
end 