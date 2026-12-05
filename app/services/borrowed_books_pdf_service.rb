require "prawn/table"
require "prawn"

class BorrowedBooksPdfService
  def initialize(student)
    @student = student
  end

  def generate
    Prawn::Document.new do |pdf|
      pdf.text "Library Management System", size: 20, style: :bold
      pdf.move_down 10

      pdf.text "Student: #{@student.username}"
      pdf.text "Email: #{@student.email}"
      pdf.move_down 20

      pdf.text "Currently borrowed book", size: 20, style: :bold

      statuses = @student.statuses.includes(book_copy: :book).where(return_at: nil)

      if statuses.empty?
        pdf.text "No currently borrowing records"
      else
        table_data = [
          ["Book Name","Barcode","Barrowed Date", "Due Date"]
        ]

        statuses.each do |status|
          table_data << [
            status.book_copy.book.title,
            status.book_copy.barcode,
            status.barrowed_at.strftime("%d-%m-%Y"),
            status.due_at.strftime("%d-%m-%Y")
          ]
        end
        pdf.table(table_data, header: true, width: pdf.bounds.width)  
      end
    end.render
  end
end