class Suggestion < ApplicationRecord
  validates :title, presence: true
  validates :description, presence: true
end
