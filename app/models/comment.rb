class Comment < ApplicationRecord
  validates :content, length: { minimum: 2, too_short: "content is too short (minimum is 2 characters)" }
  validates :content, length: { maximum: 150, too_long: "content is too long (maximum is 150 characters)" }

  belongs_to :post
  belongs_to :user

  has_many :likes, as: :likeable
end
