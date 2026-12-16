require "rails_helper"

RSpec.describe BookMailer, type: :mailer do

  describe "#book_available" do
    let(:student) { create(:student) }
    let(:book) { create(:book) }

    let(:mail) do
      described_class.with(
        student: student,
        book: book
      ).book_available
    end

    it "sends the email to the correct student" do
      expect(mail.to).to eq([student.email])
    end

    it "uses the correct subject" do
      expect(mail.subject)
        .to eq("Your requested book is available")
    end
  
    it "includes student and book details in the HTML email" do
      html_body = mail.html_part.body.decoded

      expect(html_body).to include(student.username)
      expect(html_body).to include(book.title)
    end

    it "includes book details in the text email" do
      text_body = mail.text_part.body.decoded

      expect(text_body).to include(book.title)
      expect(text_body).to include(student.username)
    end
  end

  describe "#borrow_confirmation" do
  let(:student) { create(:student) }

  let(:book) do
    create(:book, title: "Practical Ruby")
  end

  let(:book_copy) do
    create(:book_copy, book: book)
  end

  let(:status) do
    create(
      :status,
      student: student,
      book_copy: book_copy
    )
  end

  let(:pdf_generator) do
    instance_double(WickedPdf)
  end

  let(:pdf_content) do
    "%PDF-1.4 fake-pdf-content"
  end

  before do
    allow(WickedPdf)
      .to receive(:new)
      .and_return(pdf_generator)

    allow(pdf_generator)
      .to receive(:pdf_from_string)
      .and_return(pdf_content)
  end

  let(:mail) do
    described_class.with(status: status).borrow_confirmation
  end

  it "sends the email to the correct student" do
    expect(mail.to).to eq([student.email])
  end

  it "uses the correct subject" do
    expect(mail.subject)
      .to eq("Book borrowing confirmation")
  end

  it "includes student and book details in the email" do
    html_body = mail.html_part.body.decoded

    expect(html_body).to include(student.username)
    expect(html_body).to include(book.title)
  end

  it "attaches the borrowing receipt PDF" do
    attachment = mail.attachments["borrowing_receipt.pdf"]

    expect(attachment).to be_present

    expect(attachment.mime_type).to eq("application/pdf")

    expect(attachment.body.decoded).to eq(pdf_content)
  end
end
end