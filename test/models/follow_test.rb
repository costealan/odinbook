require "test_helper"

class FollowTest < ActiveSupport::TestCase
  def setup
    @pending = follows(:one)
  end
  test "a new follow has pending status by default" do
    assert Follow.create(followed: users(:user_001), follower: users(:user_002)).pending_status?
  end

  test "status can be changed from pending to accepted" do
    assert @pending.pending_status?
    @pending.accepted_status!
    assert @pending.accepted_status?
  end

  test "status can be changed from pending to declined" do
    assert @pending.pending_status?
    @pending.declined_status!
    assert @pending.declined_status?
  end
  test "status can be changed from accepted to declined" do
    assert @pending.pending_status?
    @pending.accepted_status!
    assert @pending.accepted_status?
    @pending.declined_status!
    assert @pending.declined_status?
  end

  test "status cannot be changed from declined to accepted" do
    assert @pending.pending_status?
    @pending.declined_status!
    assert @pending.declined_status?
    assert_raises(ActiveRecord::RecordInvalid) do
      @pending.accepted_status!
    end
  end
end
