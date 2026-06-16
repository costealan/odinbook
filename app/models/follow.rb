class Follow < ApplicationRecord
  validates :follower_id, uniqueness: { scope: :followed_id }
  validate :declined_request

  enum :status, { pending: 0, accepted: 1, declined: 2 }, suffix: true

  belongs_to :follower, class_name: "User"
  belongs_to :followed, class_name: "User"

  private

  def declined_request
    errors.add(:status, message: "cannot modify a declined request, make a new one") if status_was === "declined" && status_changed?
  end
end
