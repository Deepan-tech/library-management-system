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

  @statuses = @student.statuses.includes(book_copy: :book)

  receipt_html = render_to_string(
    partial: "receipt",
    formats: [ :html ],
    layout: false,
    locals: {
      student: @student,
      statuses: @statuses
    }
  )

  pdf = WickedPdf.new.pdf_from_string(
    receipt_html,
    page_size: "A4"
  )

  attachments["borrowing_receipt.pdf"] = pdf

  mail(
    to: @student.email,
    subject: "Book borrowing confirmation"
  )
end

  def signin_confirmation
    @student = params[:student]
     mail(
      to: @student.email,
      subject: "Book borrowing confirmation"
    )
  end
end