class DashboardController < ApplicationController
  def index
    @mindset_tips = MindsetTip.includes(:videos).order(created_at: :desc)
    @videos = Video.includes(:mindset_tip).order(created_at: :desc)
  end

  def crawl
    CrawlMindsetTipsJob.perform_later
    redirect_to root_path, notice: 'Started crawling for new mindset tips'
  end

  def approve_video
    video = Video.find(params[:id])
    video.update!(status: 'approved')
    ProduceVideoJob.perform_later(video.id)
    redirect_to root_path, notice: 'Video approved and queued for production'
  end
end 