class Blog < ApplicationRecord
  belongs_to :admin_user
  has_rich_text :content

  validates :title, presence: true
  validates :slug, uniqueness: true, presence: true
  validates :content, presence: true

  scope :published, -> { where(published: true).order(published_at: :desc) }

  before_validation :generate_slug, on: :create

  def to_param
    slug
  end

  private

  def generate_slug
    self.slug ||= title.parameterize
  end


  def live?
    published && (published_at.nil? || published_at <= Time.current)
  end
end
