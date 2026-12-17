class DocumentShare < ApplicationRecord
  PERMISSIONS = %w[view edit].freeze

  belongs_to :document
  belongs_to :user

  validates :permission, inclusion: { in: PERMISSIONS }
  validates :user_id, uniqueness: { scope: :document_id }
  validate :not_the_owner

  private

  def not_the_owner
    errors.add(:user, "is already the owner") if document && user_id == document.owner_id
  end
end
