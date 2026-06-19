class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  after_create :build_default_profile

  has_many :outgoing_follow_requests, -> { pending_status }, class_name: "Follow", foreign_key: "follower_id", dependent: :destroy
  has_many :outgoing_pending_user, through: :outgoing_follow_requests, source: :followed

  has_many :incoming_follow_requests, -> { pending_status }, class_name: "Follow", foreign_key: "followed_id", dependent: :destroy
  has_many :incoming_pending_users, through: :incoming_follow_requests, source: :follower

  has_many :outgoing_follows, -> { accepted_status }, class_name: "Follow", foreign_key: "follower_id", dependent: :destroy
  has_many :followed_users, through: :outgoing_follows, source: :followed

  has_many :incoming_follows, -> { accepted_status }, class_name: "Follow", foreign_key: "followed_id", dependent: :destroy
  has_many :followers, through: :incoming_follows, source: :follower

  has_many :declined_outgoing_requests, -> { declined_status }, class_name: "Follow", foreign_key: "follower_id", dependent: :destroy

  has_many :declined_incoming_request, -> { declined_status }, class_name: "Follow", foreign_key: "followed_id", dependent: :destroy

  has_one :profile, dependent: :destroy

  has_many :posts, dependent: :destroy

  has_many :comments, dependent: :destroy

  private
  def build_default_profile
    default_name = self.email.split("@")[0]
    build_profile(name: default_name)
  end
end
