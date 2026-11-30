class Student < ApplicationRecord
  belongs_to :department, optional: true

  has_many :statuses, dependent: :restrict_with_error

  has_many :book_availability_subscriptions, dependent: :destroy
  has_many :subscribed_books,
           through: :book_availability_subscriptions,
           source: :book

  has_secure_password

  validates :username, presence: true
  validates :email, presence: true, uniqueness: true

  before_validation :username_must, on: :create
  after_validation :username_check

  def username_must
    if username.blank?
      self.username = email
    end
  end

  def username_check
    Rails.logger.info("Name assigned to email")
  end
end
