class AddPreviousBookToBooks < ActiveRecord::Migration[8.1]
  def change
    add_reference :books, 
                  :previous_book, 
                   foreign_key: {to_table: :books},
                   index: true
  end
end
