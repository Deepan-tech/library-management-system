class BooksFinder
  def initialize(params)
    @params = params
  end

  def call
    books = Book.all

    if @params[:title].present?
      books = books.where("books.title ILIKE ?", "%#{@params[:title]}%")
    end

    if @params[:author_id].present?
      books = books.where(author_id: @params[:author_id])
    end

    if @params[:genre_id].present?
      books = books.where(genre_id: @params[:genre_id])
    end

    books
  end
end 