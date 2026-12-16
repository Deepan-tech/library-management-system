class BorrowingReminderJob < ApplicationJob
  queue_as :default

  def perform(student_id)
    student = Student.find_by(id: student_id)

    return unless student

    BookMailer.with(student: student).borrowing_reminder.deliver_now
  end
end