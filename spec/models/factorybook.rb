require "rails_helper"

RSpec.describe Book, type: :model do
  describe "validations" do
    it "is valid with an author and genre" do
      book = build(:book, :with_custom_title, title: "Design Patterns")

      expect(book).to be_valid
    end
  end

  describe "associations" do
    it "belongs to an author" do
      book = build(:book)

      expect(book.author).to be_present
      book = build(:book)
    end

    it "belongs to a genre" do
      book = build(:book)

      expect(book.genre).to be_present
    end
  end

  describe "scopes" do
    it "returns books from the database" do
      book = create(:book)

      expect(Book.all).to include(book)
    end
  end
end