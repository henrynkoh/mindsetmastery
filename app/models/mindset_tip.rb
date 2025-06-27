class MindsetTip < ApplicationRecord
  has_many :videos, dependent: :destroy
  
  validates :topic, presence: true, uniqueness: true
  validates :industry, presence: true
  validates :source_url, presence: true
end
