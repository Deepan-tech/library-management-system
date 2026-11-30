class Author < ApplicationRecord
    has_many :books 
    accepts_nested_attributes_for :books

    belongs_to :publisher, optional: true

    has_many :reviews, as: :reviewable, dependent: :destroy
end
