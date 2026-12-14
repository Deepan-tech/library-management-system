require "rails_helper"

RSpec.describe BooksFinder, type: :model do
  describe "#call" do
    let!(:ruby_book) do
      create(:book, title: "Ruby on Rails")
    end

    let!(:python_book) do
      create(:book, title: "Python Programming")
    end

    it "returns all books when no filters are provided" do
      result = described_class.new({}).call

      expect(result).to match_array([
        ruby_book,
        python_book
      ])
    end

    it "returns books matching the title" do
  result = described_class.new(title: "Ruby").call

  expect(result).to contain_exactly(ruby_book)
end
  end
end
