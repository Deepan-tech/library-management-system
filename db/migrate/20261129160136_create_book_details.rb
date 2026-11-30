class CreateBookDetails < ActiveRecord::Migration[8.1]
  def change
    create_table :book_details do |t|
      t.references :book, null: false, foreign_key: true, index: { unique: true }
      t.string :edition
      t.string :language
      t.integer :page_count

      t.timestamps
    end
  end
end
