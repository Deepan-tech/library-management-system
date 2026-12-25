require "rails_helper"

RSpec.describe "Book cover images", type: :request do
  let!(:admin) { create(:admin) }
  let!(:author) { create(:author) }
  let!(:genre) { create(:genre) }

  before do
    post login_path, params: {
      email: admin.email,
      password: "Password123!"
    }
  end

  describe "POST /books" do
    it "creates a book with an uploaded cover image" do
      expect {
        post books_path, params: {
          book: {
            title: "Active Storage Testing",
            author_id: author.id,
            genre_id: genre.id,
            cover_image: fixture_file_upload(
              "/book_cover.jpg",
              "image/jpeg"
            )
          }
        }
      }.to change(Book, :count).by(1)

      book = Book.find_by!(title: "Active Storage Testing")

      expect(book.cover_image.attached?).to be(true)

      expect(book.cover_image.filename.to_s)
        .to eq("book_cover.jpg")
    end
  end

  describe "PATCH /books/:id" do
    it "uploads a cover image to an existing book" do
      book = create(
        :book,
        author: author,
        genre: genre
      )

      patch book_path(book), params: {
        book: {
          cover_image: fixture_file_upload(
            "/book_cover.jpg",
            "image/jpeg"
          )
        }
      }

      expect(response).to redirect_to(
        showbook_genre_path(genre.id)
      )

      expect(book.reload.cover_image.attached?).to be(true)
    end

    it "replaces the existing cover image" do
      book = create(
        :book,
        author: author,
        genre: genre
      )

      old_path = Rails.root.join(
        "spec/fixtures/files/book_cover.jpg"
      )

      File.open(old_path) do |image|
        book.cover_image.attach(
          io: image,
          filename: "book_cover.jpg",
          content_type: "image/jpeg"
        )
      end

      old_blob_id = book.cover_image.blob.id

      patch book_path(book), params: {
        book: {
          cover_image: fixture_file_upload(
            "/replacement_cover.jpg",
            "image/jpeg"
          )
        }
      }

      book.reload

      expect(book.cover_image.attached?).to be(true)

      expect(book.cover_image.filename.to_s)
        .to eq("replacement_cover.jpg")

      expect(book.cover_image.blob.id).not_to eq(old_blob_id)
    end
  end

  describe "GET /showbook/:id" do
  it "displays the uploaded cover image and download link" do
    book = create(
      :book,
      author: author,
      genre: genre
    )

    image_path = Rails.root.join(
      "spec/fixtures/files/book_cover.jpg"
    )

    File.open(image_path) do |image|
      book.cover_image.attach(
        io: image,
        filename: "book_cover.jpg",
        content_type: "image/jpeg"
      )
    end

    get showbook_genre_path(genre.id)

    expect(response).to have_http_status(:ok)
    expect(response.body).to include("book_cover.jpg")
    expect(response.body).to include("Download Image")

    download_path = rails_blob_path(
      book.cover_image,
      disposition: "attachment"
    )

    expect(response.body).to include(download_path)
  end

  it "displays a placeholder when a book has no cover image" do
    create(
      :book,
      author: author,
      genre: genre
    )

    get showbook_genre_path(genre.id)

    expect(response).to have_http_status(:ok)
    expect(response.body).to include("No Cover Image")
  end
end
end