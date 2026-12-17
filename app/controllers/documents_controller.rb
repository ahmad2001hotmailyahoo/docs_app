class DocumentsController < ApplicationController
  before_action :set_document, only: %i[show update]

  def index
    @owned  = current_user.documents.order(updated_at: :desc)
    @shared = current_user.shared_documents.includes(:owner).order(updated_at: :desc)
  end

  def show
    @access = @document.access_for(current_user)
  end

  def create
    doc = current_user.documents.create!(title: "Untitled")
    redirect_to doc
  end

  def update
    head :not_implemented # built in the editor step
  end

  private

  # Every action goes through this check: no access means 404, so existence isn't leaked
  def set_document
    @document = Document.find(params[:id])
    head :not_found unless @document.access_for(current_user)
  end
end
