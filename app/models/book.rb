class Book < ApplicationRecord
  belongs_to :author, optional: true
  belongs_to :genre

  
  has_one :publisher, through: :author
  
  belongs_to :previous_book,
            class_name: "Book",
            optional: true
  
  has_many :sequals,
            class_name: "Book",
            foreign_key: :previous_book_id

  has_many :reviews, as: :reviewable, dependent: :destroy

  has_and_belongs_to_many :tags

  has_one :book_detail, dependent: :destroy

  has_many :book_availability_subscriptions, dependent: :destroy

  has_many :subscribed_students,
            through: :book_availability_subscriptions,
            source: :student

  has_many :book_copies, dependent: :destroy
  has_one_attached :cover_image

  validates :title, presence: true

  scope :by_genre, ->(genre_id) {
    where(genre_id: genre_id)
  }

  before_validation :normalize_title

private

def normalize_title
  self.title = title.strip if title.present?
end
end