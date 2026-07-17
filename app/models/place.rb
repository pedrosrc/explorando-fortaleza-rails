class Place < ApplicationRecord
  has_many :place_categories, dependent: :destroy
  has_many :categories, through: :place_categories

  has_one_attached  :cover_image
  has_many_attached :gallery_images
end
