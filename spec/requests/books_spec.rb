
require "rails_helper"

RSpec.describe "Books", type: :request do
  describe "GET /books" do
    it "returns a successful response" do
      get books_path

      expect(response).to have_http_status(:ok)
    end

    it "displays the books table" do
      get books_path

      expect(response.body).to include('id="books-table"')
      expect(response.body).to include("<th>Title</th>")
      expect(response.body).to include("<th>ISBN</th>")
    end
  end

  describe "GET /books.json" do
    it "returns a successful JSON responce" do
      get books_path(format: :json)

      expect(response).to have_http_status(:ok)
      expect(response.media_type).to eq("application/json")
    end

    it "returns the existing book records" do
     book = create(:book)

     get books_path(format: :json)

     expect(response).to have_http_status(:ok)
     expect(response.body).to include(book.title)
    end

    it "return expected json format" do
      get books_path(format: :json)

      json = JSON.parse(response.body)

      expect(json).to be_a(Hash)
      expect(json["data"]).to be_a(Array)
    end
  end
end
