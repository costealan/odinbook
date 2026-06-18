class Follow < ApplicationRecord
  validates :follower_id, uniqueness: { scope: :followed_id }
  validate :declined_request_change, :accepted_request_change

  enum :status, { pending: 0, accepted: 1, declined: 2 }, suffix: true

  belongs_to :follower, class_name: "User"
  belongs_to :followed, class_name: "User"

  private

  def declined_request_change
    errors.add(:status, message: "cannot modify a declined request, make a new one") if status_was === "declined" && status_changed?
  end


  def accepted_request_change
    errors.add(:status, message: "cannot modify an accepted request, only delete it") if status_was === "accepted" && status_changed?
  end
end
