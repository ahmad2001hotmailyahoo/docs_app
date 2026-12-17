class Document < ApplicationRecord
  belongs_to :owner, class_name: "User"
  has_many :document_shares, dependent: :destroy

  validates :title, presence: true, length: { maximum: 200 }

  ALLOWED_TAGS = %w[h1 h2 h3 p br strong em u b i ul ol li].freeze

  before_validation :sanitize_content

  # Single source of truth for authorization: :owner, :edit, :view, or nil
  def access_for(user)
    return :owner if owner_id == user.id
    share = document_shares.find_by(user_id: user.id)
    share&.permission&.to_sym
  end

  private

  def sanitize_content
    self.content = ActionController::Base.helpers.sanitize(content.to_s, tags: ALLOWED_TAGS, attributes: [])
  end
end
