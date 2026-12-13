require "rails_helper"

RSpec.describe "Books", type: :request do
  describe "GET /books" do
    it "returns a successful response" do
      get books_path

      expect(response).to have_http_status(:ok)
    end

    it "displays the existing book" do
      book = create(:book)

      get books_path

      expect(response.body).to include(book.title)
    end
  end
end