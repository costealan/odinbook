class Follow < ApplicationRecord
  validate :declined_request

  enum :status, { pending: 0, accepted: 1, declined: 2 }, suffix: true

  private

  def declined_request
    errors.add(:status, message: "cannot modify a declined request, make a new one") if status_was === "declined" && status_changed?
  end
end
