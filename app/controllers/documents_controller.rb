class DocumentsController < ApplicationController
  before_action :set_document, only: %i[show update]

  def index
		owned  = current_user.documents.includes(:owner)
		shared = current_user.shared_documents.includes(:owner, :document_shares)

		@counts = { owned: owned.size, shared: shared.size }
		@counts[:all] = @counts[:owned] + @counts[:shared]
		@tab = %w[all owned shared].include?(params[:tab]) ? params[:tab] : "all"

		rows = []
		rows += owned.map { |doc| [doc, :owner] } unless @tab == "shared"
		unless @tab == "owned"
			rows += shared.map do |doc|
				[doc, doc.document_shares.find { |share| share.user_id == current_user.id }.permission]
			end
		end

		@rows = rows.sort_by { |doc, _role| doc.updated_at }.reverse
	end

  def show
  end

  def create
    doc = current_user.documents.create!(title: "Untitled")
    redirect_to doc
  end

  def update
    unless %i[owner edit].include?(@access)
			return render json: { errors: ["You have view-only access to this document."] }, status: :forbidden
		end

    if @document.update(document_params)
      render json: { updated_at: @document.updated_at }
    else
      render json: { errors: @document.errors.full_messages }, status: :unprocessable_entity
    end
  end

	def import
		file = params[:file]
		return redirect_to(root_path, alert: "Please choose a file to upload.") if file.blank?

		doc = DocumentImporter.call(file, current_user)
		redirect_to doc, notice: "Imported \"#{doc.title}\"."
	rescue DocumentImporter::Error, ActiveRecord::RecordInvalid => e
		redirect_to root_path, alert: e.message
	end

  private

  # Every action goes through this check: no access means 404, so existence isn't leaked
  def set_document
    @document = Document.find(params[:id])
    @access = @document.access_for(current_user)
    head :not_found unless @access
  end

  def document_params
    params.require(:document).permit(:title, :content)
  end
end
