require "rails_helper"

RSpec.describe Book, type: :model do
  describe "book setup using before hook" do
   it "is invalid without a genre" do
  book = Book.new(author: Author.new, genre: nil)

  expect(book).not_to be_valid
end
  end
end

RSpec.describe Book, type: :model do
  describe "association" do
    it "belongs to an author" do
      author = Author.new
      book = Book.new(author: author)

      expect(book.author).to eq(author)
    end

    it "belongs to genre" do
      genre = Genre.new
      book = described_class.new(genre: genre)

      expect(book.genre).to eq(genre)
    end

    it "has many book copies" do
      book = Book.new
      book_copy = book.book_copies.build
      expect(book_copy.book).to eq(book)
    end
  end
end

RSpec.describe Book, type: :model do
  describe "by_genre" do
    let!(:author) do
      Author.create!(author_name:"sarvesh")
    end

    let!(:genre) do
      Genre.create!(genre_name:"comick")
    end

    let!(:matching_book) do
      Book.create!(
        title: "Solo leveling",
        genre: genre,
        author: author
      )
    end
    it "returns book belonging to the given genre" do
      result = Book.by_genre(genre.id)

      expect(result).to include(matching_book)
    end
  end
end

RSpec.describe Book, type: :model do
  describe "before_validation callback" do
    it "removes leading and trailing spaces from the title" do
      book = described_class.new(title: "  Ruby on Rails  ")

      book.valid?

      expect(book.title).to eq("Ruby on Rails")
    end
  end

  describe "validations" do
  it "is invalid without a title" do
    book = build(:book, title: nil)

    expect(book).not_to be_valid
    expect(book.errors[:title]).to be_present
  end
end

  describe "publisher association" do
    it "returns publisher through it's author" do
      publisher = create(:publisher)
      author = create(:author, publisher: publisher)
      book = create(:book, author: author)

      expect(book.publisher).to eq(publisher)
    end
  end

  describe "dependent destroy" do
  it "destroys associated book copies when the book is destroyed" do
    book = create(:book)
    book_copy = create(:book_copy, book: book)

    expect {
      book.destroy
    }.to change(BookCopy, :count).by(-1)

    expect(BookCopy.exists?(book_copy.id)).to be(false)
  end
end
end 


#Rspec for Active storage , image testing
#
describe "cover_image_attachemnt" do
  it "attaches and persist the cover images" do
    book = create(:book)

    image_path = Rails.root.join("spec/fixtures/files/book_cover.jpg")

    File.open(image_path) do |image|
      book.cover_image.attach(
        io: image,
        filename: "book_cover.jpg",
        content_type: "image/jpg"
      )
    end

    expect(book.cover_image.attached?).to be(true)

    book.reload

    expect(book.cover_image.attached?).to be(true)
    expect(book.cover_image.filename.to_s).to eq("book_cover.jpg")
    expect(book.cover_image.content_type).to eq("image/jpeg")
  end
end