class Department < ApplicationRecord
  has_many :students, dependent: :destroy
  
  validates :department_name, presence: true
end
