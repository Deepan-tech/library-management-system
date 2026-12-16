require "rails_helper"

RSpec.describe "Borrowings", type: :request do
  let!(:student) { create(:student) }
  let!(:book_copy) { create(:book_copy) }

  before do
    post login_path, params: {
      email: student.email,
      password: "Password123!"
    }
  end

  describe "POST /books/:id/borrow" do
    it "requests a borrowing confirmation email after borrowing" do
      parameterized_mailer = double("ParameterizedMailer")
      message_delivery = double("MessageDelivery")

      allow(BookMailer)
        .to receive(:with)
        .with(status: kind_of(Status))
        .and_return(parameterized_mailer)

      allow(parameterized_mailer)
        .to receive(:borrow_confirmation)
        .and_return(message_delivery)

      expect(message_delivery)
        .to receive(:deliver_later)

      expect {
        post borrow_book_path(book_copy)
      }.to change(Status, :count).by(1)

      expect(response).to redirect_to("/my-books")

      expect(book_copy.reload.copy_status).to eq("borrowed")
    end
  end
end