class Neighbourhood < ApplicationRecord
  has_many :trees

   validates :name, presence: true, uniqueness: true
end
