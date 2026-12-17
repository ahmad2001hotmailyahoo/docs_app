# app/models/user.rb
class User < ApplicationRecord
  has_many :documents, foreign_key: :owner_id, dependent: :destroy
  has_many :document_shares, dependent: :destroy
  has_many :shared_documents, through: :document_shares, source: :document

  validates :name, presence: true
  validates :email, presence: true, uniqueness: true
end
