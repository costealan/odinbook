class Follow < ApplicationRecord
  enum :status, { pending: 0, accepted: 1, declined: 2 }, suffix: true
end
