require "test_helper"

class BookTest < ActiveSupport::TestCase
  test "book can be initialized with a title" do
    book = Book.new(title: "Ruby on Rails")
    assert_equal "Ruby on Rails", book.title
  end

  test "Book is saved or not" do
    book = Book.new()
  end
end