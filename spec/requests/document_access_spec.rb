require "rails_helper"

RSpec.describe "Document access", type: :request do
  let(:owner) { User.create!(name: "Owner", email: "owner@test.com") }
  let(:other) { User.create!(name: "Other", email: "other@test.com") }
  let(:doc) { owner.documents.create!(title: "Private", content: "<p>Hi</p>") }

  before { post session_path(user_id: other.id) }

  it "hides the document from a user without access" do
    get document_path(doc)
    expect(response).to have_http_status(:not_found)
  end

  it "stops a viewer from editing" do
    doc.document_shares.create!(user: other, permission: "view")
    patch document_path(doc), params: { document: { title: "Changed" } }, as: :json
    expect(response).to have_http_status(:forbidden)
    expect(doc.reload.title).to eq("Private")
  end
end
