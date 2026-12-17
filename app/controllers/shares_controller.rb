class SharesController < ApplicationController
  before_action :set_document

  def create
    user = User.find_by(email: params[:email].to_s.strip.downcase)
    return redirect_to(@document, alert: "No user with that email.") unless user

    share = @document.document_shares.new(user: user, permission: params[:permission])
    if share.save
      redirect_to @document, notice: "Shared with #{user.name} (#{share.permission})."
    else
      redirect_to @document, alert: share.errors.full_messages.to_sentence
    end
  end

  def destroy
    @document.document_shares.find(params[:id]).destroy
    redirect_to @document, notice: "Access removed."
  end

  private

  # Only the owner can manage sharing; everyone else gets a 404
  def set_document
    @document = current_user.documents.find_by(id: params[:document_id])
    render_no_access unless @document
  end
end
