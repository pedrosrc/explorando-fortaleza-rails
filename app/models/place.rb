class Place < ApplicationRecord
  has_many :place_categories, dependent: :destroy
  has_many :categories, through: :place_categories

  has_one_attached  :cover_image
  has_many_attached :gallery_images

  scope :search_by_term, ->(term) {
    next all if term.blank?

    where("name ILIKE :t OR description ILIKE :t", t: "%#{sanitize_sql_like(term)}%")
  }

  scope :by_category_slug, ->(slug) {
    next all if slug.blank?

    joins(:categories).where(categories: { slug: slug })
  }
end
