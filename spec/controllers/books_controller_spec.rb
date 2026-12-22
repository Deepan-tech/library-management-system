require "rails_helper"

RSpec.describe BooksController, type: :controller do
  let!(:author) {create("author")}
  let!(:genre) {create("genre")}
   
  render_views

  let(:valid_attributes) do
    {   
      title: "Ruby on Rails",
      isbn: "9780132350884",
      edition: "First Edition",
      author_id: author.id,
      genre_id: genre.id
    }
  end
  #----------------------testing for POST Action-------------------------------
  describe "POST #create" do
    context "with valid parameters" do
      it "create a new book" do
        expect{
          post :create, params: {book: valid_attributes}
      }.to change(Book, :count).by(1)
      end

      it "redirect to the genre's book page" do
        post :create, params: {book: valid_attributes}

        expect(response).to redirect_to(showbook_genre_path(genre.id))
      end
    end
    
   context "with invalid parameter" do
     it "does not create a book when title missing" do
       invalid_attributes = valid_attributes.merge(title: "")

       expect{
        post :create, params: {book: invalid_attributes}
     }.not_to change(Book, :count)

     expect(response).to have_http_status(:unprocessable_content)
     expect(response).to render_template(:new)
     end

     it "Does not create a book when genre is missing" do
       invalid_attributes = valid_attributes.except(:genre_id)

       expect{
           post :create, params: {book: invalid_attributes}
     }.not_to change(Book, :count)

     expect(response).to have_http_status(:unprocessable_content)
     expect(response).to render_template(:new)
     end

     it "does not create book when author id is invalid" do
       invalid_attributes = valid_attributes.merge(author_id: -1)

       expect{
        post :create, params: {book: invalid_attributes}
     }.not_to change(Book, :count)

     expect(response).to have_http_status(:unprocessable_content)
     expect(response).to render_template(:new)
     end
   end
  end

  #-----------------------------testing for GET#index action-------------------
  describe "GET#index" do
    it "Returns successful message" do
      get :index

      expect(response).to have_http_status(:ok)
    end

    it "Display available genres" do
      get :index
      expect(response.body).to include(genre.genre_name)
    end

    it "Handle the empty genre collection" do
      allow(Genre).to receive(:all).and_return([])

      get :index
      expect(response).to have_http_status(:ok)
      expect(response.body).to include("All Genres")
    end
  end

   #-----------------------------testing for GET#show action---------------------------------
   describe "GET #show" do
     let!(:book) {create(:book)}

     before do
       allow(BookDetailsCache).to receive(:fetch).and_return({})
     end

     it "Return a successful response for existing book" do
       get :show, params: {id: book.id}

       expect(response).to have_http_status(:ok)
       expect(response).to render_template(:show)
       expect(response.body).to include(book.title)
     end

     it "Test BookDetailsCaceh.fetch with book id" do
       expect(BookDetailsCache).to receive(:fetch).with(book.id.to_s).and_return({})

       get :show, params: {id: book.id}
     end

     it "raises error when book does not exist" do
       expect{
        get :show, params: {id: 9999}
     }.to raise_error(ActiveRecord::RecordNotFound)
     end
   end

   #-----------------------------testing for GET#edit action---------------------------------
   
describe "GET #edit" do
  let!(:book) { create(:book) }

  it "returns a successful response" do
    get :edit, params: { id: book.id }

    expect(response).to have_http_status(:ok)
  end

  it "displays the existing book details" do
    get :edit, params: { id: book.id }

    expect(response.body).to include(book.title)
    expect(response).to render_template(:edit)
  end

  it "raises an error when the book does not exist" do
    expect {
      get :edit, params: { id: 999999 }
    }.to raise_error(ActiveRecord::RecordNotFound)
  end
end
  #-----------------------------testing for PATCH#update action---------------------------------
  
describe "PATCH #update" do
  let!(:book) { create(:book) }

  context "with valid parameters" do
    it "updates the book details" do
      patch :update, params: {
        id: book.id,
        book: { title: "Updated Ruby on Rails" }
      }
      expect(book.reload.title).to eq("Updated Ruby on Rails")
    end

    it "redirects to the genre's books page" do
      patch :update, params: {
        id: book.id,
        book: { title: "Updated Ruby on Rails" }
      }
      expect(response).to redirect_to(showbook_genre_path(book.genre_id))
    end
  end

  context "with invalid parameters" do

    it "does not update the book when title is empty" do
      original_title = book.title

      patch :update, params: {
        id: book.id,
        book: { title: "" }
      }

      expect(book.reload.title).to eq(original_title)
      expect(response).to have_http_status(:unprocessable_content)
      expect(response).to render_template(:edit)
    end
  end

  it "raises an error when the book does not exist" do
    expect {
      patch :update, params: {
        id: 999999,
        book: { title: "Updated title" }
      }
    }.to raise_error(ActiveRecord::RecordNotFound)
  end
end

 #-----------------------------testing for DELETE#destroy action---------------------------------
  describe "DELETE #destroy" do
  let!(:book) { create(:book) }

  context "with an existing book" do
    it "deletes the book from the database" do
      expect {
        delete :destroy, params: { id: book.id }
      }.to change(Book, :count).by(-1)
    end

    it "redirects to the books index page" do
      delete :destroy, params: { id: book.id }

      expect(response).to redirect_to(books_path)
    end

    it "returns a see other response" do
      delete :destroy, params: { id: book.id }

      expect(response).to have_http_status(:see_other)
    end
  end

  context "with a nonexistent book" do
    it "raises an ActiveRecord::RecordNotFound error" do
      expect {
        delete :destroy, params: { id: 999999 }
      }.to raise_error(ActiveRecord::RecordNotFound)
    end
  end
end
end