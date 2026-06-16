require "test_helper"

class FollowTest < ActiveSupport::TestCase
  test "a new follow has pending status by default" do
    assert Follow.create(followed: users(:user_001), follower: users(:user_002)).pending_status?
  end

  test "status can be changed from pending to accepted" do
    request = Follow.create(followed: users(:user_001), follower: users(:user_002))
    assert request.pending_status?
    request.accepted_status!
    assert request.accepted_status?
  end

  test "status can be changed from pending to declined" do
    request = Follow.create(followed: users(:user_001), follower: users(:user_002))
    assert request.pending_status?
    request.declined_status!
    assert request.declined_status?
  end
  test "status can be changed from accepted to declined" do
    request = Follow.create(followed: users(:user_001), follower: users(:user_002))
    assert request.pending_status?
    request.accepted_status!
    assert request.accepted_status?
    request.declined_status!
    assert request.declined_status?
  end

  test "status cannot be changed from declined to accepted" do
    request = Follow.create(followed: users(:user_001), follower: users(:user_002))
    assert request.pending_status?
    request.declined_status!
    assert request.declined_status?
    assert_raises(ActiveRecord::RecordInvalid) do
      request.accepted_status!
    end
  end
end
