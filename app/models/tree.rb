class Tree < ApplicationRecord
  belongs_to :category, optional: true
  belongs_to :neighbourhood, optional: true

  validates :common_name, presence: true
  validates :botanical_name, presence: true
end
