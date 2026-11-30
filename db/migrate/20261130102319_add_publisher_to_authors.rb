class AddPublisherToAuthors < ActiveRecord::Migration[8.1]
  def change
    add_reference :authors, :publisher,  foreign_key: true
  end
end
