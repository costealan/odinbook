class Post < ApplicationRecord
  validates :title, length: { minimum: 3, too_short: "title is too short (minimum is 3 characters)" }
  validates :title, length: { maximum: 300, too_long: "title is too long (maximum is 300 characters)" }
  validates :content, length: { minimum: 3, too_short: "content is too short (minimum is 3 characters)" }
  validates :content, length: { maximum: 10000, too_long: "content is too long (maximum is 10,000 characters)" }

  belongs_to :user
  has_many :comments, dependent: :destroy

  has_many :likes, as: :likeable
end
