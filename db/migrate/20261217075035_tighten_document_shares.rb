class TightenDocumentShares < ActiveRecord::Migration[8.0]
  def change
    change_column_default :document_shares, :permission, from: nil, to: "edit"
    change_column_null :document_shares, :permission, false, "edit"
    add_index :document_shares, [:document_id, :user_id], unique: true
  end
end
