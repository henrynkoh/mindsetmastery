class Video < ApplicationRecord
  belongs_to :mindset_tip
  
  validates :script, presence: true
  validates :status, presence: true, inclusion: { in: %w[pending approved produced uploaded failed] }
  
  before_validation :set_default_status, on: :create
  
  private
  
  def set_default_status
    self.status ||= 'pending'
  end
end
