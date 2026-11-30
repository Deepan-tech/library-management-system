class BookMailer < ApplicationMailer
  def book_available
    @student = params[:student]
    @book = params[:book]

    mail(
      to: @student.email,
      subject: "Your requested book is available"
    )
  end
end