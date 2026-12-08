require "rails_helper"

RSpec.describe Book, type: :model do
  let(:book) do
    described_class.new(title: "Ruby on Rails")
  end

  let!(:another_book) do
    described_class.new(title: "PostgreSQL")
  end

  describe "using let" do
    it "returns the assigned title" do
      expect(book.title).to eq("Ruby on Rails")
    end

    it "reuses the same object within an example" do
      expect(book).to equal(book)
    end
  end

  describe "using let!" do
    it "returns the assigned title" do
      expect(another_book.title).to eq("PostgreSQL")
    end

    it "creates a new object for each example" do
      expect(another_book).to be_a(Book)
    end
  end
end