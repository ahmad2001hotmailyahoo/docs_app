class CreateDocuments < ActiveRecord::Migration[8.0]
  def change
    create_table :documents do |t|
      t.references :owner, null: false, foreign_key: { to_table: :users }
      t.string :title, null: false, default: "Untitled"
      t.text :content, null: false, default: ""

      t.timestamps
    end
  end
end
