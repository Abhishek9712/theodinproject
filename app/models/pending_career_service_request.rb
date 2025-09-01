class PendingCareerServiceRequest < ApplicationRecord
    belongs_to :user
    belongs_to :career_service
    
    enum status: { pending: 0, approved: 1, rejected: 2 }
    
    validates :monkcoins_deducted, presence: true, numericality: { greater_than: 0 }
    
    serialize :form_data, JSON
    
    scope :recent, -> { order(created_at: :desc) }
    
    after_update :send_status_email, if: :saved_change_to_status?
    
    def can_be_refunded?
      rejected? && monkcoins_deducted > 0
    end
    
    def refund_monkcoins!
      return false unless can_be_refunded?
      
      user.increment!(:monkcoins, monkcoins_deducted)
      CareerServiceMailer.refund_processed(self).deliver_now
      true
    end
    
    private
    
    def send_status_email
      case status
      when 'approved'
        CareerServiceMailer.approved(self).deliver_now
      when 'rejected'
        CareerServiceMailer.rejected(self).deliver_now
        refund_monkcoins!
      end
    end
  end