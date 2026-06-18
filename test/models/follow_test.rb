require "test_helper"

class FollowTest < ActiveSupport::TestCase
  def setup
    @new_request = follows(:one)
  end
  test "a new follow has pending status by default" do
    assert Follow.create(followed: users(:user_001), follower: users(:user_002)).pending_status?
  end

  test "status can be changed from pending to accepted" do
    assert @new_request.pending_status?
    @new_request.accepted_status!
    assert @new_request.accepted_status?
  end

  test "status can be changed from pending to declined" do
    assert @new_request.pending_status?
    @new_request.declined_status!
    assert @new_request.declined_status?
  end
  test "status cannot be changed from declined to accepted" do
    assert @new_request.pending_status?
    @new_request.declined_status!
    assert @new_request.declined_status?
    assert_raises(ActiveRecord::RecordInvalid) do
      @new_request.accepted_status!
    end
  end

  test "if status goes from accepted to declined the instance is deleted" do
    @new_request.accepted_status!
    assert_raises(ActiveRecord::RecordInvalid) do
      @new_request.declined_status!
    end
  end
end
