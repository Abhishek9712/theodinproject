class CareerService < ApplicationRecord
    has_many :pending_career_service_requests, dependent: :destroy
    
    validates :name, presence: true
    validates :cost_in_monkcoins, presence: true, numericality: { greater_than: 0 }
    validates :service_type, presence: true
    
    scope :active, -> { where(active: true) }
    scope :available, -> { where(active: true, coming_soon: false) }
    scope :coming_soon, -> { where(coming_soon: true) }
    
    def available?
      active? && !coming_soon?
    end
  end