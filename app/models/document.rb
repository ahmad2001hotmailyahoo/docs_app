class Document < ApplicationRecord
  belongs_to :owner, class_name: "User"
  has_many :document_shares, dependent: :destroy

  validates :title, presence: true, length: { maximum: 200 }

  # Single source of truth for authorization: :owner, :edit, :view, or nil
  def access_for(user)
    return :owner if owner_id == user.id
    share = document_shares.find_by(user_id: user.id)
    share&.permission&.to_sym
  end
end
