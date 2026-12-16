require "rails_helper"

RSpec.describe BorrowingReminderJob, type: :job do
  describe "#perform" do
    let(:student) { create(:student) }

    it "sends a borrowing reminder email" do
      mailer = double("BookMailer")
      message = double("MailDelivery")

      allow(BookMailer)
        .to receive(:with)
        .with(student: student)
        .and_return(mailer)

      allow(mailer)
        .to receive(:borrowing_reminder)
        .and_return(message)

      expect(message).to receive(:deliver_now)

      described_class.perform_now(student.id)
    end

    it "does not send an email when student does not exist" do
      expect(BookMailer).not_to receive(:with)

      described_class.perform_now(-1)
    end
  end
end