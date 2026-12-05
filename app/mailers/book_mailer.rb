class BookMailer < ApplicationMailer
  def book_available
    @student = params[:student]
    @book = params[:book]

    mail(
      to: @student.email,
      subject: "Your requested book is available"
    )
  end

  def borrow_confirmation
    @status = params[:status]
    @student = @status.student
    @book = @status.book_copy.book

    pdf_data = BorrowedBooksPdfService.new(@student).generate

    attachments["my_barrowed_books.pdf"] = {
      mime_type: "application/pdf",
      content: pdf_data
    }

    mail(
      to: @student.email,
      subject: "Book borrowing confirmation"
    )
  end
end