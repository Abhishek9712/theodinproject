class CareerService < ApplicationRecord
    has_many :career_service_requests, dependent: :destroy

    enum state: { live: 0 ,coming_soon: 1,full: 2,deprecated: 3}
    
    validates :name, presence: true
    validates :cost_in_monkcoins, presence: true, numericality: { greater_than: 0 }
    validates :service_type, presence: true
    
    scope :active, -> { where(active: true) }
    scope :available, -> { where(active: true, state: 0) }
    scope :coming_soon, -> { where(state: 1) }

    
    def available?
      active? && !coming_soon?
    end
  end